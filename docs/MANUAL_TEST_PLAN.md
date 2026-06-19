# Manual Test Plan

Automated tests should replace these manual checks where practical.

## Dedicated Server Launch

Setup:

- Build the production jar.
- Use a local development run directory only.
- Accept the EULA only in that local development run directory.

Action:

- Launch the configured NeoForge server run.
- Wait for the server to reach its normal ready state.
- Stop it cleanly.

Expected:

- Registry loading succeeds.
- Datapack loading succeeds.
- World creation succeeds.
- No client-only class-loading errors.
- No registry freeze, codec, missing required dependency, decoder, or encoder errors.

Logs to inspect:

- `ERROR`
- `FATAL`
- `Exception`
- `NoSuchMethodError`
- `NoClassDefFoundError`
- `ClassNotFoundException`
- `DecoderException`
- `EncoderException`
- `registry`
- `codec`
- `missing model`
- `missing texture`
- `invalid recipe`
- `datapack`

## Client Launch

Setup:

- Install the verified production jar with required dependencies.
- Do not install Forestry CE at the same time.

Action:

- Launch Minecraft 1.21.1 NeoForge.
- Open a creative world.
- Check the Forestry creative tab and Patchouli book.

Expected:

- Main menu loads.
- World loads.
- Forestry tab contents appear.
- Patchouli book opens.
- No missing model or missing texture spam.

## Core Gameplay Smoke Tests

| Area | Action | Expected |
| --- | --- | --- |
| Bees | Place apiary with valid bee and frame setup. | Processing progresses and produces expected products. |
| Trees | Place and grow Forestry saplings. | Saplings grow into expected trees; pollinated leaves render correctly. |
| Butterflies | Spawn or encounter butterflies. | Entity behavior works without log errors. |
| Multifarm | Build a minimal farm multiblock. | Farm structure forms and inventories persist. |
| Factory machine | Run one recipe in each machine. | Inputs, outputs, fluids, and progress synchronize. |
| Backpacks | Store and reload items. | Inventory persists across save/load. |
| Mail | Send a letter through the mailbox flow. | Letter reaches expected target or returns documented error. |
