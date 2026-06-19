# Port Status

Date: 2026-06-18, America/Toronto local workspace time.

Branch: `immersive-forestry/1.21.1`

Starting upstream commit: `1cd6cd4c05abf479ccb6085243fe13d02a95cb22`

Current local commit: not yet committed at the time this file was written.

## Versions

- Java: 21.0.11, Eclipse Adoptium Temurin
- Gradle: 9.2.1
- Minecraft: 1.21.1
- NeoForge: 21.1.230
- Forestry base version: 2.10.0
- Immersive Forestry test version: 2.10.1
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

Full logs are retained in ignored `.gradle/codex-baseline`.

## Current Build Result

Clean compile passes.

Full build passes.

Runtime jar output after the version bump is expected under `build/libs` after
the next clean build.

## Current Datagen Result

Datagen passes. A second post-fix datagen run reported `written: 0`, confirming
no repeated generated-resource drift for the stabilized English entries.

Known datagen warning: ModKit logs `Failed to fetch registry minecraft:enchantment
for translation`. The command still exits 0.

## Current Server Result

Dedicated server validation has not been completed yet.

## Next Concrete Blocker

Run milestone validation after the fork docs and metadata are committed:

1. `.\gradlew.bat clean build --console=plain`
2. `.\gradlew.bat runData --console=plain`
3. `git diff --check`
4. Dedicated server launch validation with clean shutdown.

Gameplay parity is not complete until the parity matrix rows have runtime and
test evidence.
