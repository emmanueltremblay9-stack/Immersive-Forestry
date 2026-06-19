# Parity Matrix

Status meanings:

- Verified: command or test evidence exists in this fork.
- Partial: compile/build evidence exists, but runtime or parity coverage is incomplete.
- Pending: no direct validation yet.
- Deferred: phase-two feature, not part of baseline parity.

| Subsystem | 1.20.1 reference | 1.21.1 compile | Datagen | Runtime | Tests | Status | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Core registries and module loading | Present upstream | Passes compile | Passes | Pending server/client | Missing | Partial | `runData` registered 15 modules. |
| Items, blocks, fluids, block entities | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Registry-level runtime still needs launch verification. |
| Bees and bee genetics | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Datagen registered 69 bee species and 114 mutations. |
| Apiaries and alvearies | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs in-game processing tests. |
| Frames and bee effects | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs bee-cycle validation. |
| Trees, fruits and tree genetics | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Datagen registered 50 tree species and 42 mutations. |
| Butterfly genetics and behavior | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Datagen registered 35 butterfly species. |
| Multifarms and farm components | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Manual translations stabilized for shared farm block keys. |
| Engines and energy handling | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs NeoForge energy runtime validation. |
| Factory machines | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs machine recipe and inventory tests. |
| Carpenter | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs recipe processing test. |
| Centrifuge | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs recipe processing test. |
| Fermenter | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs fluid and recipe tests. |
| Fabricator | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs recipe and GUI validation. |
| Moistener | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs process validation. |
| Squeezer | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs fluid output validation. |
| Still | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs process validation. |
| Bottler | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs fluid container validation. |
| Rain tank | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs weather/runtime validation. |
| Analyzer | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs genetics display validation. |
| Escritoire | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs GUI mini-game validation. |
| Backpacks | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs inventory persistence validation. |
| Crates | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs storage validation. |
| Mail and letters | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Manual translation stabilized for letter variants. |
| Villager integration | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs profession/trade validation. |
| World generation | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs new-world validation. |
| Hives | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs worldgen and drops validation. |
| Fluid containers | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs fill/drain validation. |
| Charcoal systems | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs gameplay validation. |
| Sorting systems | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs filter logic validation. |
| Circuit boards and electron tubes | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs socket behavior validation. |
| Patchouli documentation | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Requires in-client book validation. |
| JEI integration | Present upstream | Passes compile | Passes | Pending client | Missing | Partial | Optional integration needs client validation. |
| KubeJS integration | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Optional integration loaded during datagen. |
| Curios integration | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Optional integration loaded during datagen. |
| Datagen | Present upstream | Passes compile | Passes | N/A | Missing | Verified | Second post-fix run reported `written: 0`. |
| Client rendering | Present upstream | Passes compile | Passes | Pending client | Missing | Partial | Needs client launch and model/texture scan. |
| Dedicated server compatibility | Present upstream | Passes compile | Passes | Pending server | Missing | Pending | Must still launch server and inspect logs. |
| Saved data and network serialization | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs round-trip tests. |
| Existing configuration behavior | Present upstream | Passes compile | Passes | Pending | Missing | Partial | Needs generated config/runtime validation. |
| Existing API behavior for add-ons | Present upstream | Passes compile | N/A | Pending | Missing | Partial | Needs API compatibility audit and tests. |
| Industrial Sawmill | Not baseline | N/A | N/A | N/A | Missing | Deferred | Phase two only after baseline gates pass. |
| Resin Tapper | Not baseline | N/A | N/A | N/A | Missing | Deferred | Phase two only after baseline gates pass. |
| Biomass Fermenter | Not baseline | N/A | N/A | N/A | Missing | Deferred | Phase two only after baseline gates pass. |
| Mechanical Tree Feller | Not baseline | N/A | N/A | N/A | Missing | Deferred | Phase two only after earlier machines are stable. |
| Optional Immersive Engineering integration | Not baseline | N/A | N/A | N/A | Missing | Deferred | No copied code or assets; optional only. |
