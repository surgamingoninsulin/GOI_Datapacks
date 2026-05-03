# Changelog

All notable changes to this project are documented here.

## A0.0.2 - 2026-03-18

### Changed

- Reworked machine interaction to fence-click activation with the Slimefun Activator.
- Reworked both machines to use dropper center slot `4` recipe-token crafting.
- Added dropper-facing-player validation for both machine structures.
- Added output chest behavior:
  - If chest/trapped chest is directly in front of dropper face, insert crafted output there.
  - Otherwise play fake dispense effect and insert crafted output into the dropper (no dropped entity).

### Added

- New machine handlers:
  - `slimefun:machine/try_fence_here`
  - `slimefun:machine/advanced_crafter/process_fence`
  - `slimefun:machine/advanced_crafter/process_dropper`
  - `slimefun:machine/advanced_smeltery/process_fence`
  - `slimefun:machine/advanced_smeltery/process_dropper`
- Shared dropper helper functions:
  - `slimefun:machine/dropper_consume_slot4_one`
  - `slimefun:machine/dropper_decrement_slot4`
- Output dispatch system:
  - `slimefun:machine/output/dispatch`
  - Per-item output handlers under `data/slimefun/function/machine/output/`
- Block tags:
  - `slimefun:machine_fences`
  - `slimefun:output_chests`

### Documentation

- Updated all markdown docs to match new structures and token-crafting flow.

## A0.0.1 - 2026-03-18

### Added

- Initial Slimefun datapack MVP for Minecraft 1.21.11+.
- Machine systems:
  - Advanced Crafter
  - Advanced Smeltery
- 12 machine recipes with custom-named outputs.
- Machine runtime lifecycle:
  - Structure validation
  - Recipe matching
  - Input consumption
  - Craft timer processing
  - Output spawning
  - Abort on controller break
- Named activator stick flow:
  - `slimefun:player/give_activator`
  - `slimefun:player/on_activator_use`
  - `slimefun:use_activator` advancement
- Load/tick integration:
  - `minecraft:load` -> `slimefun:system/load`
  - `minecraft:tick` -> `slimefun:system/tick`
- Player guide trigger:
  - `/trigger slimefun_help`
- Debug tools:
  - `slimefun:debug/print_recipe_registry`
  - `slimefun:debug/nearby_machines`
- Recipe source data files:
  - `recipe_sources/advanced_crafter.json`
  - `recipe_sources/advanced_smeltery.json`

### Changed

- Datapack folder renamed:
  - `Datapack/slimfun` -> `Datapack/slimefun`
- Pack metadata updated to array-based min/max format ranges for 1.21.11+ compatibility.

### Removed

- Legacy empty folders from old scaffold:
  - `data/advancement`
  - `data/function`
