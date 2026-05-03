execute unless block ~ ~ ~ #slimefun:machine_fences run return 0

# Advanced Crafting Table:
# y0 crafting_table, y1 fence, y2 dropper
execute if score #sf.handled sf.state matches 0 if block ~ ~-1 ~ minecraft:crafting_table if block ~ ~1 ~ minecraft:dropper run function slimefun:machine/advanced_crafter/process_fence

# Advanced Furnace (renamed blast furnace):
# y1 iron_bar, fence, iron_bar
# y0 nether_bricks, dropper, nether_bricks
# y-1 air, fire, air
# y-2 air, netherrack, air
execute if score #sf.handled sf.state matches 0 if block ~1 ~ ~ minecraft:iron_bars if block ~-1 ~ ~ minecraft:iron_bars if block ~ ~-1 ~ minecraft:dropper if block ~1 ~-1 ~ minecraft:nether_bricks if block ~-1 ~-1 ~ minecraft:nether_bricks if block ~1 ~-2 ~ minecraft:air if block ~-1 ~-2 ~ minecraft:air if block ~ ~-2 ~ minecraft:fire if block ~1 ~-3 ~ minecraft:air if block ~-1 ~-3 ~ minecraft:air if block ~ ~-3 ~ minecraft:netherrack run function slimefun:machine/advanced_smeltery/process_fence
