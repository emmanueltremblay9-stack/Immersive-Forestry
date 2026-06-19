# Immersive Forestry Features

Phase-two Immersive Forestry features are deferred until baseline Forestry CE
1.21.1 parity is proven by compile, build, datagen, dedicated server, runtime,
and test evidence.

## Planned IDs

- `forestry:industrial_sawmill`
- `forestry:resin_tapper`
- `forestry:biomass_fermenter`
- `forestry:mechanical_tree_feller`
- `forestry:sawdust`
- `forestry:bark`
- `forestry:resin`
- `forestry:biomass`

## Industrial Sawmill

Planned behavior:

- NeoForge energy machine.
- Data-driven `forestry:industrial_sawing` recipes.
- Codec and StreamCodec serializer.
- Configurable energy and duration.
- Multiple output slots.
- Transactional input consumption and output insertion.
- JEI and Patchouli documentation.
- GameTests.

Default recipe example:

- 1 log -> 6 matching planks plus sawdust.

## Resin Tapper

Planned behavior:

- Server-side resin harvesting.
- Tagged compatible living tree logs.
- No tree destruction.
- No global per-tick tree scan.
- Datapack-defined tappable logs.
- Persisted state and safe removal behavior.

## Biomass Fermenter

Planned behavior:

- Powered/fluid machine.
- Data-driven recipes.
- Item and fluid capabilities.
- Codec and StreamCodec serializer.
- No infinite recipe loops.

## Mechanical Tree Feller

Planned behavior:

- Server-side only.
- Bounded queue and configurable per-operation limits.
- No force-loaded chunks.
- Respect NeoForge events and block-break permissions.
- Optional automatic replanting.
- Stress tests for large trees.

## Optional Immersive Engineering Integration

Rules:

- Optional only.
- No hard runtime dependency without explicit approval.
- No copied Immersive Engineering code or assets.
- Use capabilities, tags, public APIs, and resource conditions.
- Base mod must start without Immersive Engineering installed.
