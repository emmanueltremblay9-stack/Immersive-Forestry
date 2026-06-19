# Port Status

Date: 2026-06-19, America/Toronto local workspace time.

Branch: `immersive-forestry/1.21.1`

Starting upstream commit: `1cd6cd4c05abf479ccb6085243fe13d02a95cb22`

Last verified local commit before the 2.10.2 bug-hunt pass: `5d3e3120b`

## Versions

- Java: 21.0.11, Eclipse Adoptium Temurin
- Gradle: 9.2.1
- Minecraft: 1.21.1
- NeoForge: 21.1.230
- Forestry base version: 2.10.0
- Immersive Forestry test version: 2.10.2
- Patchouli: 1.21.1-93
- JEI: 19.27.0.340
- KubeJS: 2101.7.2-build.368
- Curios: 9.5.1

## Commands Executed

| Command | Exit | Result |
| --- | ---: | --- |
| `.\gradlew.bat --version --console=plain` | 0 | Gradle and Java toolchain verified. |
| `.\gradlew.bat clean compileJava --console=plain` | 0 | Java compilation passed. |
| `.\gradlew.bat build --console=plain` | 0 | Full build passed; tests were `NO-SOURCE`; javadoc emitted warnings. |
| `.\gradlew.bat runData --console=plain` | 0 | Datagen passed but initially rewrote unstable generated English entries. |
| `.\gradlew.bat runData --console=plain` | 0 | Confirmed repeated drift before the fix. |
| `.\gradlew.bat runData --console=plain` | 0 | Post-fix datagen passed and rewrote the stabilized language file once. |
| `.\gradlew.bat runData --console=plain` | 0 | Post-fix second datagen passed with `written: 0`. |
| `.\gradlew.bat clean build --console=plain` | 0 | Fork-branded runtime jar, sources jar, API jar, and javadoc jar built. |
| `.\gradlew.bat runData --console=plain` | 0 | Milestone datagen passed after clean build with no generated-resource drift. |
| `git diff --check` | 0 | No whitespace errors. |
| `.\install-mod.ps1 -SkipBuild` | 0 | Installed verified production jar into the NeoForge 1.21.1 Prism LAB mods directory. |
| `powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\validate-run-server-rcon.ps1` | 0 | Dedicated server started, accepted RCON stop, saved all dimensions, and exited cleanly. |
| `.\install-mod.ps1 -SkipBuild` | 0 | 2.10.2 install pass verifies the required Patchouli dependency in the active Prism LAB mods directory. |

Full build/datagen logs are retained in ignored `.gradle/codex-baseline`.
Runtime server validation logs are retained in ignored `.gradle/codex-runtime`.

## Current Build Result

Clean compile passes.

Full build passes.

Runtime jar output after the version bump:

- `build/libs/immersive-forestry-1.21.1-2.10.2.jar`

## Current Datagen Result

Datagen passes. A second post-fix datagen run reported `written: 0`, confirming
no repeated generated-resource drift for the stabilized English entries.

Known datagen warning: ModKit logs `Failed to fetch registry minecraft:enchantment
for translation`. The command still exits 0.

## Current Server Result

Dedicated server validation passed using `tools/validate-run-server-rcon.ps1`.

Evidence:

- Startup marker: `Done (2.004s)! For help, type "help"`
- RCON response: `Stopping the server`
- Shutdown markers: `Stopping server`, `Saving worlds`, and `ThreadedAnvilChunkStorage: All dimensions are saved`
- Gradle/server exit code: 0

## Current Install Result

`install-mod.ps1` reads the built jar's required dependency declarations and
verifies Patchouli in the same active Prism LAB mods directory as the Forestry
runtime jar.

## Next Concrete Blocker

Gameplay parity is not complete until the parity matrix rows have runtime and
test evidence. Client launch validation is still separate from the dedicated
server smoke test.
