# Migration

No intentional registry ID, recipe ID, API package, world-save data, genetics,
machine inventory, Patchouli book ID, or JEI category migration has been made in
this initial fork identity slice.

The mod ID remains `forestry`.

The fork remains a replacement for Forestry CE and cannot be installed beside
Forestry CE.

## Version History

| Version | Migration impact |
| --- | --- |
| 2.10.1 | Fork branding, notice docs, deterministic generated English entries. No intended gameplay data migration. |

## Future Rule

If an ID or serialized format must change:

1. Document the reason here.
2. Add a migration path or data fixer where practical.
3. Add a regression test.
4. Never silently discard player data.
