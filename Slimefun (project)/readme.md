# Slimefun Datapack (A0.0.1)

Slimefun-inspired datapack + resourcepack for Minecraft Java Edition **1.21.11+**.

## Versions

- Datapack format: `94.x`
- Resourcepack format: `75.x`
- Project version: `A0.0.1`

## Included Features

- 2 machine types:
  - Advanced Crafting Table
  - Advanced Furnace (renamed blast-furnace machine)
- 12 custom Slimefun-style outputs
- Named activator tool flow
- In-game help trigger
- Debug functions

## Installation

1. Put `Datapack/slimefun` into your world `datapacks` folder.
2. Put `Resourcepack/slimefun` into your Minecraft `resourcepacks` folder and enable it.
3. Start world/server on Minecraft **1.21.11+**.
4. Run `/reload`.

## Usage

1. Get activator:
   - `/function slimefun:player/give_activator`
2. Show guide:
   - `/trigger slimefun_help`
3. Place the machine structure exactly as documented in `structures.md`.
4. Put a recipe token item in dropper center slot `4`.
5. Click the machine fence with **Slimefun Activator**.
5. If a chest is in front of the dropper, crafted output goes into that chest.
6. If no chest is in front, a fake dispense effect plays and the crafted item is inserted into the dropper inventory (no world item drop).

## Machine Structures

### Advanced Crafting Table

- `y+0`: `minecraft:crafting_table` (ground / feet height)
- `y+1`: any `#minecraft:fences` block (click this)
- `y+2`: `minecraft:dropper` (must face player)

### Advanced Furnace

- `y+1`: `iron_bars`, `nether_brick_fence` (center), `iron_bars`
- `y+0`: `nether_bricks`, `dropper` (center, faces player), `nether_bricks`
- `y-1`: `air`, `fire` (center), `air`
- `y-2`: `air`, `netherrack` (center), `air`

## Recipe Tokens

- Full token list and 3x3 recipe sections are in `RECIPES.md`.
- Token item must be in dropper center slot `4`.
- One item is consumed per successful craft.

## Developer Commands

- Print recipe registry:
  - `/function slimefun:debug/print_recipe_registry`
- Show nearby machine markers/states:
  - `/function slimefun:debug/nearby_machines`

## Extra Docs

- Structures: `structures.md`
- Recipes: `RECIPES.md`
- Changelog: `CHANGELOG.md`

## Notes

- This MVP focuses on stable machine crafting behavior.
- Custom visuals use renamed/lore vanilla items (no custom models yet).
