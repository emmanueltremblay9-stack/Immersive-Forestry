param(
    [string] $RconPassword = "codex-validation",
    [int] $RconPort = 25575,
    [int] $StartupTimeoutSeconds = 480,
    [int] $ShutdownTimeoutSeconds = 180
)

$ErrorActionPreference = "Stop"

function Get-RepoRoot {
    $root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")).Path
    if (-not (Test-Path -LiteralPath (Join-Path $root "gradlew.bat"))) {
        throw "Could not find gradlew.bat from $PSScriptRoot"
    }
    return $root
}

function Set-ServerProperty {
    param(
        [string[]] $Lines,
        [string] $Key,
        [string] $Value
    )

    $updated = $false
    $result = foreach ($line in $Lines) {
        if ($line -match "^$([regex]::Escape($Key))=") {
            $updated = $true
            "$Key=$Value"
        } else {
            $line
        }
    }

    if (-not $updated) {
        $result += "$Key=$Value"
    }

    return $result
}

function Enable-DevServerRcon {
    param(
        [string] $ServerPropertiesPath,
        [string] $Password,
        [int] $Port
    )

    if (-not (Test-Path -LiteralPath $ServerPropertiesPath)) {
        $serverDir = Split-Path -Parent $ServerPropertiesPath
        New-Item -ItemType Directory -Path $serverDir -Force | Out-Null
        Set-Content -LiteralPath $ServerPropertiesPath -Encoding ASCII -Value @(
            "enable-rcon=true",
            "rcon.password=$Password",
            "rcon.port=$Port"
        )
        return
    }

    $lines = Get-Content -LiteralPath $ServerPropertiesPath
    $lines = Set-ServerProperty -Lines $lines -Key "enable-rcon" -Value "true"
    $lines = Set-ServerProperty -Lines $lines -Key "rcon.password" -Value $Password
    $lines = Set-ServerProperty -Lines $lines -Key "rcon.port" -Value ([string] $Port)
    Set-Content -LiteralPath $ServerPropertiesPath -Encoding ASCII -Value $lines
}

function New-RconPacketBytes {
    param(
        [int] $Id,
        [int] $Type,
        [string] $Payload
    )

    $payloadBytes = [System.Text.Encoding]::UTF8.GetBytes($Payload)
    $length = 4 + 4 + $payloadBytes.Length + 2
    $ms = [System.IO.MemoryStream]::new()
    $writer = [System.IO.BinaryWriter]::new($ms)
    $writer.Write([int] $length)
    $writer.Write([int] $Id)
    $writer.Write([int] $Type)
    $writer.Write($payloadBytes)
    $writer.Write([byte] 0)
    $writer.Write([byte] 0)
    $writer.Flush()
    $bytes = $ms.ToArray()
    $writer.Dispose()
    $ms.Dispose()
    return $bytes
}

function Read-ExactBytes {
    param(
        [System.IO.Stream] $Stream,
        [int] $Count
    )

    $buffer = New-Object byte[] $Count
    $offset = 0
    while ($offset -lt $Count) {
        $read = $Stream.Read($buffer, $offset, $Count - $offset)
        if ($read -le 0) {
            throw "Unexpected end of RCON stream"
        }
        $offset += $read
    }
    return $buffer
}

function Read-RconPacket {
    param([System.IO.Stream] $Stream)

    $lengthBytes = Read-ExactBytes -Stream $Stream -Count 4
    $length = [BitConverter]::ToInt32($lengthBytes, 0)
    $body = Read-ExactBytes -Stream $Stream -Count $length
    $id = [BitConverter]::ToInt32($body, 0)
    $type = [BitConverter]::ToInt32($body, 4)
    $payloadLength = [Math]::Max(0, $length - 10)
    $payload = [System.Text.Encoding]::UTF8.GetString($body, 8, $payloadLength)
    [pscustomobject]@{
        Id = $id
        Type = $type
        Payload = $payload
    }
}

function Invoke-RconCommand {
    param(
        [string] $Password,
        [int] $Port,
        [string] $Command
    )

    $lastError = $null
    for ($attempt = 1; $attempt -le 30; $attempt++) {
        $client = $null
        try {
            $client = [System.Net.Sockets.TcpClient]::new()
            $client.Connect("127.0.0.1", $Port)
            $stream = $client.GetStream()

            $auth = New-RconPacketBytes -Id 77 -Type 3 -Payload $Password
            $stream.Write($auth, 0, $auth.Length)
            $authResponse = Read-RconPacket -Stream $stream
            if ($authResponse.Id -ne 77) {
                throw "RCON auth failed with response id $($authResponse.Id)"
            }

            $packet = New-RconPacketBytes -Id 78 -Type 2 -Payload $Command
            $stream.Write($packet, 0, $packet.Length)
            $response = Read-RconPacket -Stream $stream

            return [pscustomobject]@{
                Success = $true
                Response = $response.Payload
            }
        } catch {
            $lastError = $_.Exception.Message
            Start-Sleep -Seconds 1
        } finally {
            if ($null -ne $client) {
                try {
                    $client.Close()
                } catch {
                }
            }
        }
    }

    return [pscustomobject]@{
        Success = $false
        Response = $lastError
    }
}

$repo = Get-RepoRoot
$serverProperties = Join-Path $repo "run\server\server.properties"
Enable-DevServerRcon -ServerPropertiesPath $serverProperties -Password $RconPassword -Port $RconPort

$logDir = Join-Path $repo ".gradle\codex-runtime"
New-Item -ItemType Directory -Path $logDir -Force | Out-Null
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$logPath = Join-Path $logDir "runServer-rcon-$stamp.log"

$startInfo = [System.Diagnostics.ProcessStartInfo]::new()
$startInfo.FileName = "cmd.exe"
$startInfo.Arguments = "/c `"`"$repo\gradlew.bat`" runServer --console=plain --no-daemon`""
$startInfo.WorkingDirectory = $repo
$startInfo.RedirectStandardOutput = $true
$startInfo.RedirectStandardError = $true
$startInfo.UseShellExecute = $false
$startInfo.CreateNoWindow = $true

$process = [System.Diagnostics.Process]::new()
$process.StartInfo = $startInfo
$logWriter = [System.IO.StreamWriter]::new($logPath, $false, [System.Text.UTF8Encoding]::new($false))

$started = $false
$doneLine = $null
$rconResult = $null
$forced = $false
$startupDeadline = (Get-Date).AddSeconds($StartupTimeoutSeconds)
$shutdownDeadline = $null

[void] $process.Start()
$outTask = $process.StandardOutput.ReadLineAsync()
$errTask = $process.StandardError.ReadLineAsync()

try {
    while (-not $process.HasExited) {
        if ($outTask.IsCompleted) {
            $line = $outTask.GetAwaiter().GetResult()
            if ($null -ne $line) {
                $logWriter.WriteLine($line)
                $logWriter.Flush()

                if (-not $started -and $line -match 'Done \([0-9.,]+s\)! For help, type "help"') {
                    $started = $true
                    $doneLine = $line
                    $rconResult = Invoke-RconCommand -Password $RconPassword -Port $RconPort -Command "stop"
                    $logWriter.WriteLine("[codex] RCON stop success=$($rconResult.Success) response=$($rconResult.Response)")
                    $logWriter.Flush()
                    $shutdownDeadline = (Get-Date).AddSeconds($ShutdownTimeoutSeconds)
                }

                $outTask = $process.StandardOutput.ReadLineAsync()
            }
        }

        if ($errTask.IsCompleted) {
            $line = $errTask.GetAwaiter().GetResult()
            if ($null -ne $line) {
                $logWriter.WriteLine("[stderr] $line")
                $logWriter.Flush()
                $errTask = $process.StandardError.ReadLineAsync()
            }
        }

        if (-not $started -and (Get-Date) -gt $startupDeadline) {
            $logWriter.WriteLine("[codex] startup timeout; killing process tree")
            $logWriter.Flush()
            $forced = $true
            & taskkill /PID $process.Id /T /F | ForEach-Object { $logWriter.WriteLine("[taskkill] $_") }
            break
        }

        if ($started -and $shutdownDeadline -and (Get-Date) -gt $shutdownDeadline) {
            $logWriter.WriteLine("[codex] shutdown timeout; killing process tree")
            $logWriter.Flush()
            $forced = $true
            & taskkill /PID $process.Id /T /F | ForEach-Object { $logWriter.WriteLine("[taskkill] $_") }
            break
        }

        Start-Sleep -Milliseconds 100
    }

    if (-not $process.HasExited) {
        [void] $process.WaitForExit(30000)
    }
} finally {
    $logWriter.Flush()
    $logWriter.Dispose()
}

$logText = Get-Content -LiteralPath $logPath -Raw
$serverLogPath = Join-Path $repo "run\server\logs\latest.log"
$serverLogText = if (Test-Path -LiteralPath $serverLogPath) {
    Get-Content -LiteralPath $serverLogPath -Raw
} else {
    ""
}
$evidenceText = "$logText`n$serverLogText"
$exitCode = if ($process.HasExited) { $process.ExitCode } else { $null }
$summary = [pscustomobject]@{
    ExitCode = $exitCode
    Started = $started
    RconSuccess = if ($null -ne $rconResult) { $rconResult.Success } else { $false }
    RconResponse = if ($null -ne $rconResult) { $rconResult.Response } else { $null }
    Forced = $forced
    DoneLine = $doneLine
    HasStoppingServer = ($evidenceText -match "Stopping server")
    HasSavingChunks = ($evidenceText -match "Saving chunks|Saving worlds|All dimensions are saved|ThreadedAnvilChunkStorage")
    HasBuildSuccessful = (($logText -match "BUILD SUCCESSFUL") -or $exitCode -eq 0)
    HasBuildFailed = ($evidenceText -match "BUILD FAILED")
    HasCrash = ($evidenceText -match "Crash report saved|Mod Loading has failed|Exception in thread")
    Log = $logPath
    ServerLog = $serverLogPath
}

$summary | ConvertTo-Json -Depth 4

if ($summary.ExitCode -ne 0 -or -not $summary.Started -or -not $summary.RconSuccess -or
    -not $summary.HasStoppingServer -or -not $summary.HasSavingChunks -or
    -not $summary.HasBuildSuccessful -or $summary.HasBuildFailed -or $summary.HasCrash -or
    $summary.Forced) {
    exit 1
}

exit 0
