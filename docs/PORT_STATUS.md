# Port Status

Date: 2026-06-19, America/Toronto local workspace time.

Branch: `immersive-forestry/1.21.1`

Starting upstream commit: `1cd6cd4c05abf479ccb6085243fe13d02a95cb22`

Last committed baseline before the 2.10.3/2.10.4/2.10.5/2.10.6/2.10.7 bug-hunt passes: `38e062ab8`

## Versions

- Java: 21.0.11, Eclipse Adoptium Temurin
- Gradle: 9.2.1
- Minecraft: 1.21.1
- NeoForge: 21.1.230
- Forestry base version: 2.10.0
- Immersive Forestry test version: 2.10.7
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
| `.\gradlew.bat clean build --console=plain` | 0 | 2.10.3 clean build passed; tests were `NO-SOURCE`; javadoc emitted existing warnings. |
| `.\gradlew.bat runData --console=plain` | 0 | 2.10.3 datagen passed with `written: 0`. |
| `.\install-mod.ps1 -SkipBuild -PlanOnly` | 0 | Planned replacement of the old 2.10.2 Forestry jar only; Patchouli dependency was present. |
| `.\install-mod.ps1 -SkipBuild` | 0 | Installed and hash-verified 2.10.3 in the active Prism LAB mods directory; Patchouli dependency hash matched. |
| `powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\validate-run-server-rcon.ps1` | 0 | 2.10.3 dedicated server started, accepted RCON stop, saved all dimensions, and exited cleanly. |
| `.\gradlew.bat clean build --console=plain` | 0 | 2.10.4 clean build passed; tests were `NO-SOURCE`; javadoc emitted existing warnings. |
| `.\gradlew.bat runData --console=plain` | 0 | 2.10.4 datagen passed with `written: 0`. |
| `.\install-mod.ps1 -SkipBuild -PlanOnly` | 0 | Planned replacement of the old 2.10.3 Forestry jar only; Patchouli dependency was present. |
| `.\install-mod.ps1 -SkipBuild` | 0 | Installed and hash-verified 2.10.4 in the active Prism LAB mods directory; Patchouli dependency hash matched. |
| `powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\validate-run-server-rcon.ps1` | 0 | 2.10.4 dedicated server started, accepted RCON stop, saved all dimensions, and exited cleanly. |
| `.\gradlew.bat compileJava --console=plain` | 0 | 2.10.5 defensive parsing changes compiled. |
| `.\gradlew.bat clean build --console=plain` | 0 | 2.10.5 clean build passed; tests were `NO-SOURCE`; javadoc emitted existing warnings. |
| `.\gradlew.bat runData --console=plain` | 0 | 2.10.5 datagen passed with `written: 0`. |
| `.\install-mod.ps1 -SkipBuild -PlanOnly` | 0 | Planned replacement of the old 2.10.4 Forestry jar only; Patchouli dependency was present. |
| `.\install-mod.ps1 -SkipBuild` | 0 | Installed and hash-verified 2.10.5 in the active Prism LAB mods directory; Patchouli dependency hash matched. |
| `powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\validate-run-server-rcon.ps1` | 0 | 2.10.5 dedicated server started, accepted RCON stop, saved all dimensions, and exited cleanly. |
| `.\gradlew.bat compileJava --console=plain` | 0 | 2.10.6 defensive territory, tree, leaf, and Escritoire changes compiled. |
| `.\gradlew.bat clean build --console=plain` | 0 | 2.10.6 clean build passed; tests were `NO-SOURCE`; javadoc emitted existing warnings. |
| `.\gradlew.bat runData --console=plain` | 0 | 2.10.6 datagen passed with `written: 0`. |
| `.\install-mod.ps1 -SkipBuild -PlanOnly` | 0 | Planned replacement of the old 2.10.5 Forestry jar only; Patchouli dependency was present. |
| `.\install-mod.ps1 -SkipBuild` | 0 | Installed and hash-verified 2.10.6 in the active Prism LAB mods directory; Patchouli dependency hash matched. |
| `powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\validate-run-server-rcon.ps1` | 0 | 2.10.6 dedicated server started, accepted RCON stop, saved all dimensions, and exited cleanly. |
| `.\gradlew.bat compileJava --console=plain` | 0 | 2.10.7 defensive network and recipe-memory changes compiled. |
| `.\gradlew.bat clean build --console=plain` | 0 | 2.10.7 clean build passed; tests were `NO-SOURCE`; javadoc emitted existing warnings. |
| `.\gradlew.bat runData --console=plain` | 0 | 2.10.7 datagen passed with `written: 0`. |
| `.\install-mod.ps1 -SkipBuild -PlanOnly` | 0 | Planned replacement of the old 2.10.6 Forestry jar only; Patchouli dependency was present. |
| `.\install-mod.ps1 -SkipBuild` | 0 | Installed and hash-verified 2.10.7 in the active Prism LAB mods directory; Patchouli dependency hash matched. |
| `powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\validate-run-server-rcon.ps1` | 0 | 2.10.7 dedicated server started, accepted RCON stop, saved all dimensions, and exited cleanly. |

Full build/datagen logs are retained in ignored `.gradle/codex-baseline`.
Runtime server validation logs are retained in ignored `.gradle/codex-runtime`.

## Current Build Result

Clean compile passes.

Full build passes.

Runtime jar output after the version bump:

- `build/libs/immersive-forestry-1.21.1-2.10.7.jar`

## Current Datagen Result

Datagen passes. A second post-fix datagen run reported `written: 0`, confirming
no repeated generated-resource drift for the stabilized English entries.

Known datagen warning: ModKit logs `Failed to fetch registry minecraft:enchantment
for translation`. The command still exits 0.

## Current Server Result

Dedicated server validation passed using `tools/validate-run-server-rcon.ps1`.

Evidence:

- Startup marker: `Done (1.501s)! For help, type "help"`
- RCON response: `Stopping the server`
- Shutdown markers: `Stopping server`, `Saving worlds`, and `ThreadedAnvilChunkStorage: All dimensions are saved`
- Gradle/server exit code: 0

## Current Install Result

`install-mod.ps1` reads the built jar's required dependency declarations and
verifies Patchouli in the same active Prism LAB mods directory as the Forestry
runtime jar.

2.10.7 install evidence:

- Installed jar: `C:\Users\Emmanuel Tremblay\AppData\Roaming\PrismLauncher\instances\1.21.1 TesT LaB\minecraft\mods\immersive-forestry-1.21.1-2.10.7.jar`
- Deleted old jar: `C:\Users\Emmanuel Tremblay\AppData\Roaming\PrismLauncher\instances\1.21.1 TesT LaB\minecraft\mods\immersive-forestry-1.21.1-2.10.6.jar`
- Source and installed SHA-256: `4CA315D278E899BA7BD1CCC176DB6339E6B200AD1F885F24E95620EC996AAB0A`
- Remaining Forestry jars in the active Prism LAB mods directory: 1
- Required Patchouli dependency hash match: true

## Next Concrete Blocker

Gameplay parity is not complete until the parity matrix rows have runtime and
test evidence. Client launch validation is still separate from the dedicated
server smoke test.
