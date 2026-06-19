# Immersive Forestry - Forestry CE Fork

Immersive Forestry is an unofficial community fork of
[Forestry: Community Edition](https://github.com/thedarkcolour/ForestryCE)
for Minecraft 1.21.1 and NeoForge 21.1.x.

This project is not affiliated with, endorsed by, or maintained by the original
Forestry maintainers, the Forestry CE maintainers, or the Immersive Engineering
maintainers.

## Compatibility Notice

The mod ID remains `forestry` to preserve world, recipe, API, and add-on
compatibility during the compatibility port. Because the mod ID remains
`forestry`, this fork is a replacement for Forestry CE and cannot be installed
beside Forestry CE in the same Minecraft instance.

The initial baseline goal is parity with Forestry CE on Minecraft 1.21.1. New
Immersive Forestry machines and integrations are documented but intentionally
deferred until the baseline acceptance gates pass.

## Versions

- Minecraft: 1.21.1
- Loader: NeoForge 21.1.x
- Java: 21
- Mod ID: `forestry`
- License: LGPL-3.0 for Forestry-derived code

## Dependencies

Required:

- NeoForge 21.1.x
- Patchouli

Optional integrations, where supported by the current port:

- JEI
- KubeJS
- Curios

Immersive Engineering is not a hard dependency. No Immersive Engineering code
or assets are copied into this project.

## Installation

1. Install Minecraft 1.21.1 with NeoForge 21.1.x.
2. Install the required Patchouli version listed in `gradle.properties`.
3. Place the built Immersive Forestry jar in the instance `mods` directory.
4. Do not install Forestry CE at the same time.

## Building

Use the Gradle wrapper from the repository root:

```powershell
.\gradlew.bat clean build --console=plain
```

The production runtime jar is written to `build/libs`. Exclude `sources`,
`javadoc`, `api`, `dev`, `plain`, and test jars when installing the mod.

Useful validation commands:

```powershell
.\gradlew.bat clean compileJava --console=plain
.\gradlew.bat runData --console=plain
.\gradlew.bat build --console=plain
git diff --check
```

## Current Status

See:

- `docs/PORT_STATUS.md`
- `docs/PARITY_MATRIX.md`
- `docs/KNOWN_ISSUES.md`
- `docs/MANUAL_TEST_PLAN.md`
- `docs/IMMERSIVE_FEATURES.md`

## Reporting Issues

Include:

- Minecraft version
- NeoForge version
- Immersive Forestry jar filename and SHA-256 if possible
- Full latest log or crash report
- Installed mods list
- Whether Forestry CE is also installed
- Steps to reproduce
- Expected behavior
- Actual behavior

## License And Attribution

This project is derived from LGPL-3.0 Forestry CE code. The original license is
preserved in `LICENSE.md`. Additional fork and third-party notices are in:

- `FORK_NOTICE.md`
- `THIRD_PARTY_NOTICES.md`
- `docs/ADDON_AUDIT.md`
