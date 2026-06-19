# Known Issues

## Validation Gaps

- Client launch validation has not been completed.
- The repository currently has no Java test sources; Gradle reports `test NO-SOURCE`.
- Required GameTests for genetics, machines, fluid tanks, energy storage,
  inventories, farm multiblocks, apiaries, registry IDs, and server-safe module
  initialization are not implemented yet.
- Baseline gameplay parity is not proven by compile/build alone.

## Build And Datagen Notes

- Dedicated server validation is covered by `tools/validate-run-server-rcon.ps1`,
  which starts the dev server, stops it through RCON, and checks save/shutdown
  evidence.
- `install-mod.ps1` verifies required runtime dependencies declared in the built
  jar metadata. Patchouli must be present in the active Prism LAB mods folder.
- Javadoc emits warnings for stale links and an unescaped `&` in API comments.
- Datagen logs `Failed to fetch registry minecraft:enchantment for translation`
  from ModKit, but exits 0.
- Initial datagen had nondeterministic generated English names for shared
  translation keys. This was fixed by seeding manual names in
  `ForestryEnglishProvider`.

## Feature Scope

- Phase-two Immersive Forestry machines are documented but not implemented.
- No Immersive Engineering integration has been added.
- No Forestry add-on code or assets have been imported.
