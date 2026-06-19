param(
    [string] $ModsDir = "C:\Users\Emmanuel Tremblay\AppData\Roaming\PrismLauncher\instances\1.21.1 TesT LaB\minecraft\mods",
    [string] $BuildLibsDir = "build\libs",
    [switch] $SkipBuild,
    [switch] $PlanOnly
)

$ErrorActionPreference = "Stop"

function Resolve-RepoPath([string] $Path) {
    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }

    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
}

function Read-Properties([string] $Path) {
    $result = @{}
    foreach ($line in Get-Content -LiteralPath $Path) {
        if ($line -match '^\s*([^#][^=]+?)\s*=\s*(.*?)\s*$') {
            $result[$matches[1].Trim()] = $matches[2].Trim()
        }
    }
    return $result
}

function Read-JarEntryText([string] $JarPath, [string] $EntryName) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [System.IO.Compression.ZipFile]::OpenRead($JarPath)
    try {
        $entry = $zip.GetEntry($EntryName)
        if ($null -eq $entry) {
            return $null
        }

        $reader = [System.IO.StreamReader]::new($entry.Open())
        try {
            return $reader.ReadToEnd()
        } finally {
            $reader.Dispose()
        }
    } finally {
        $zip.Dispose()
    }
}

function Read-NeoForgeMetadata([string] $JarPath) {
    $text = Read-JarEntryText $JarPath "META-INF/neoforge.mods.toml"
    if ($null -eq $text) {
        $text = Read-JarEntryText $JarPath "META-INF/mods.toml"
    }
    if ($null -eq $text) {
        return $null
    }

    $modId = $null
    $version = $null
    $displayName = $null
    if ($text -match '(?m)^\s*modId\s*=\s*"([^"]+)"') {
        $modId = $matches[1]
    }
    if ($text -match '(?m)^\s*version\s*=\s*"([^"]+)"') {
        $version = $matches[1]
    }
    if ($text -match '(?m)^\s*displayName\s*=\s*"([^"]+)"') {
        $displayName = $matches[1]
    }

    [pscustomobject]@{
        modId = $modId
        version = $version
        displayName = $displayName
        metadataPath = "META-INF/neoforge.mods.toml"
    }
}

function Read-RequiredDependencies([string] $JarPath, [string] $OwnerModId) {
    $text = Read-JarEntryText $JarPath "META-INF/neoforge.mods.toml"
    if ($null -eq $text) {
        $text = Read-JarEntryText $JarPath "META-INF/mods.toml"
    }
    if ($null -eq $text) {
        return @()
    }

    $owner = [regex]::Escape($OwnerModId)
    $pattern = '(?ms)^\s*\[\[dependencies\.' + $owner + '\]\]\s*(.*?)(?=^\s*\[\[|\z)'
    $builtIns = @("minecraft", "neoforge", "forge", "javafml")
    $dependencies = @()

    foreach ($match in [regex]::Matches($text, $pattern)) {
        $body = $match.Groups[1].Value
        if ($body -notmatch '(?m)^\s*modId\s*=\s*"([^"]+)"') {
            continue
        }

        $depModId = $matches[1]
        $required = ($body -match '(?mi)^\s*mandatory\s*=\s*true\s*$') -or ($body -match '(?mi)^\s*type\s*=\s*"REQUIRED"\s*$')
        if (-not $required -or $builtIns -contains $depModId) {
            continue
        }

        $versionRange = $null
        if ($body -match '(?m)^\s*versionRange\s*=\s*"([^"]+)"') {
            $versionRange = $matches[1]
        }

        $dependencies += [pscustomobject]@{
            modId = $depModId
            versionRange = $versionRange
        }
    }

    return $dependencies
}

function Resolve-RequiredDependencySourceJar([object] $Dependency, [hashtable] $Properties) {
    switch ($Dependency.modId) {
        "patchouli" {
            $patchouliVersion = $Properties["patchouliVersion"]
            if ([string]::IsNullOrWhiteSpace($patchouliVersion)) {
                throw "Cannot resolve Patchouli dependency: patchouliVersion is missing from gradle.properties"
            }

            $version = "$patchouliVersion-NEOFORGE"
            $cacheRoot = Join-Path $env:USERPROFILE ".gradle\caches\modules-2\files-2.1\vazkii.patchouli\Patchouli\$version"
            if (-not (Test-Path -LiteralPath $cacheRoot)) {
                throw "Patchouli dependency cache directory not found: $cacheRoot"
            }

            $jarName = "Patchouli-$version.jar"
            $matches = @(Get-ChildItem -LiteralPath $cacheRoot -Recurse -Filter $jarName)
            if ($matches.Count -ne 1) {
                $names = ($matches | ForEach-Object { $_.FullName }) -join ', '
                throw "Expected exactly one Patchouli runtime jar named '$jarName'. Found $($matches.Count): $names"
            }

            return $matches[0]
        }
        default {
            return $null
        }
    }
}

function Select-ProductionJar([string] $LibsDir, [string] $ExpectedVersion, [string] $ExpectedModId) {
    $excluded = '(sources|javadoc|api|dev|plain|test)'
    $candidates = @(Get-ChildItem -LiteralPath $LibsDir -Filter '*.jar' |
        Where-Object { $_.Name -notmatch $excluded })

    if ($candidates.Count -eq 0) {
        throw "No production jar candidates found in $LibsDir"
    }

    $matches = @()
    foreach ($candidate in $candidates) {
        $metadata = Read-NeoForgeMetadata $candidate.FullName
        if ($null -ne $metadata -and $metadata.modId -eq $ExpectedModId -and $metadata.version -eq $ExpectedVersion) {
            $matches += [pscustomobject]@{
                file = $candidate
                metadata = $metadata
            }
        }
    }

    if ($matches.Count -ne 1) {
        $names = ($candidates | ForEach-Object { $_.Name }) -join ', '
        throw "Expected exactly one runtime jar for mod '$ExpectedModId' version '$ExpectedVersion'. Candidates: $names"
    }

    return $matches[0]
}

function Get-InstalledModJars([string] $Dir, [string] $ExpectedModId) {
    $matches = @()
    if (-not (Test-Path -LiteralPath $Dir)) {
        return $matches
    }

    foreach ($jar in Get-ChildItem -LiteralPath $Dir -Filter '*.jar') {
        $metadata = Read-NeoForgeMetadata $jar.FullName
        if ($null -ne $metadata -and $metadata.modId -eq $ExpectedModId) {
            $matches += [pscustomobject]@{
                file = $jar
                metadata = $metadata
            }
        }
    }

    return $matches
}

$repoRoot = (Get-Location).Path
$properties = Read-Properties (Join-Path $repoRoot "gradle.properties")
$minecraftVersion = $properties["minecraftVersion"]
$newVersion = $properties["forestryVersion"]
$modId = "forestry"
$buildLibsFull = Resolve-RepoPath $BuildLibsDir
$modsDirFull = Resolve-RepoPath $ModsDir
$reportPath = Join-Path $repoRoot "build\install-report.json"

if (-not $SkipBuild) {
    & .\gradlew.bat clean build --console=plain
    if ($LASTEXITCODE -ne 0) {
        throw "Gradle build failed with exit code $LASTEXITCODE"
    }
}

if (-not (Test-Path -LiteralPath $modsDirFull)) {
    throw "Mods directory does not exist: $modsDirFull"
}

$selected = Select-ProductionJar $buildLibsFull $newVersion $modId
$source = $selected.file
$target = Join-Path $modsDirFull $source.Name
$oldJars = @(Get-InstalledModJars $modsDirFull $modId)
$requiredDependencies = @(Read-RequiredDependencies $source.FullName $modId)

Write-Host "Mod loader: NeoForge"
Write-Host "Mod id: $modId"
Write-Host "Minecraft version: $minecraftVersion"
Write-Host "New version: $newVersion"
Write-Host "Source jar: $($source.FullName)"
Write-Host "Target mods dir: $modsDirFull"
Write-Host "Old installed jars matched by embedded mod id '$modId':"
if ($oldJars.Count -eq 0) {
    Write-Host "  <none>"
} else {
    foreach ($old in $oldJars) {
        Write-Host "  $($old.file.FullName) [$($old.metadata.displayName) $($old.metadata.version)]"
    }
}
Write-Host "Required runtime dependencies from embedded metadata:"
if ($requiredDependencies.Count -eq 0) {
    Write-Host "  <none>"
} else {
    foreach ($dependency in $requiredDependencies) {
        $installed = @(Get-InstalledModJars $modsDirFull $dependency.modId)
        $sourceJar = Resolve-RequiredDependencySourceJar $dependency $properties
        $state = if ($installed.Count -gt 0) { "present" } else { "will copy" }
        Write-Host "  $($dependency.modId) $($dependency.versionRange) - $state - $($sourceJar.FullName)"
    }
}

if ($PlanOnly) {
    Write-Host "PlanOnly set; no files copied or deleted."
    exit 0
}

$deleted = @()
foreach ($old in $oldJars) {
    Remove-Item -LiteralPath $old.file.FullName -Force
    $deleted += $old.file.FullName
}

Copy-Item -LiteralPath $source.FullName -Destination $target -Force

$sourceHash = Get-FileHash -Algorithm SHA256 -LiteralPath $source.FullName
$targetHash = Get-FileHash -Algorithm SHA256 -LiteralPath $target
$sourceInfo = Get-Item -LiteralPath $source.FullName
$targetInfo = Get-Item -LiteralPath $target
$remaining = @(Get-InstalledModJars $modsDirFull $modId)
$targetMetadata = Read-NeoForgeMetadata $target
$dependencyReports = @()

foreach ($dependency in $requiredDependencies) {
    $dependencySource = Resolve-RequiredDependencySourceJar $dependency $properties
    $dependencyTarget = Join-Path $modsDirFull $dependencySource.Name
    $dependencyInstalledBefore = @(Get-InstalledModJars $modsDirFull $dependency.modId)
    $copiedDependency = $false

    if ($dependencyInstalledBefore.Count -eq 0) {
        Copy-Item -LiteralPath $dependencySource.FullName -Destination $dependencyTarget -Force
        $copiedDependency = $true
    } elseif ($dependencyInstalledBefore.Count -eq 1) {
        $dependencyTarget = $dependencyInstalledBefore[0].file.FullName
    } else {
        $names = ($dependencyInstalledBefore | ForEach-Object { $_.file.FullName }) -join ', '
        throw "Expected at most one installed jar for required dependency '$($dependency.modId)', found $($dependencyInstalledBefore.Count): $names"
    }

    $dependencyInstalled = @(Get-InstalledModJars $modsDirFull $dependency.modId)
    if ($dependencyInstalled.Count -ne 1) {
        throw "Expected exactly one installed jar for required dependency '$($dependency.modId)', found $($dependencyInstalled.Count)"
    }

    $dependencySourceHash = Get-FileHash -Algorithm SHA256 -LiteralPath $dependencySource.FullName
    $dependencyTargetHash = Get-FileHash -Algorithm SHA256 -LiteralPath $dependencyInstalled[0].file.FullName
    $dependencyReports += [ordered]@{
        modId = $dependency.modId
        versionRange = $dependency.versionRange
        sourceJar = $dependencySource.FullName
        installedJar = $dependencyInstalled[0].file.FullName
        copied = $copiedDependency
        sourceSha256 = $dependencySourceHash.Hash
        installedSha256 = $dependencyTargetHash.Hash
        hashMatch = ($dependencySourceHash.Hash -eq $dependencyTargetHash.Hash)
        metadata = $dependencyInstalled[0].metadata
    }
}

$report = [ordered]@{
    modLoader = "NeoForge"
    modId = $modId
    modName = $targetMetadata.displayName
    minecraftVersion = $minecraftVersion
    previousVersion = ($oldJars | Select-Object -First 1).metadata.version
    newVersion = $newVersion
    sourceJar = $source.FullName
    installedJar = $target
    deletedOldJars = $deleted
    sourceSize = $sourceInfo.Length
    installedSize = $targetInfo.Length
    sourceSha256 = $sourceHash.Hash
    installedSha256 = $targetHash.Hash
    hashMatch = ($sourceHash.Hash -eq $targetHash.Hash)
    remainingJarsForMod = @($remaining | ForEach-Object { $_.file.FullName })
    remainingJarCountForMod = $remaining.Count
    requiredDependencies = $dependencyReports
    metadata = $targetMetadata
}

New-Item -ItemType Directory -Force -Path (Split-Path -Parent $reportPath) | Out-Null
$report | ConvertTo-Json -Depth 8 | Out-File -LiteralPath $reportPath -Encoding utf8

if (-not $report.hashMatch) {
    throw "Installed jar hash mismatch"
}
if ($remaining.Count -ne 1) {
    throw "Expected exactly one installed jar for mod '$modId', found $($remaining.Count)"
}
if ($targetMetadata.modId -ne $modId -or $targetMetadata.version -ne $newVersion) {
    throw "Installed jar metadata mismatch"
}
foreach ($dependencyReport in $dependencyReports) {
    if (-not $dependencyReport.hashMatch) {
        throw "Installed required dependency '$($dependencyReport.modId)' hash mismatch"
    }
}

Write-Host "Installed jar: $target"
Write-Host "Source SHA-256: $($sourceHash.Hash)"
Write-Host "Installed SHA-256: $($targetHash.Hash)"
Write-Host "Hash match: true"
Write-Host "Remaining jars for mod '$modId': $($remaining.Count)"
foreach ($dependencyReport in $dependencyReports) {
    Write-Host "Required dependency '$($dependencyReport.modId)': $($dependencyReport.installedJar) [hash match: $($dependencyReport.hashMatch)]"
}
Write-Host "Report: $reportPath"
