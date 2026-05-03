execute if score @s sf.state matches 101 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/reinforced_alloy_ingot
execute if score @s sf.state matches 102 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/steel_plate
execute if score @s sf.state matches 103 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/basic_circuit_board
execute if score @s sf.state matches 104 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/bronze_plate
execute if score @s sf.state matches 105 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/carbon_chunk
execute if score @s sf.state matches 106 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/machine_core

execute if score @s sf.state matches 201 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/aluminum_ingot
execute if score @s sf.state matches 202 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/brass_ingot
execute if score @s sf.state matches 203 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/bronze_ingot
execute if score @s sf.state matches 204 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/steel_ingot
execute if score @s sf.state matches 205 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/hardened_glass
execute if score @s sf.state matches 206 at @s run loot spawn ~ ~0.8 ~ loot slimefun:items/nether_alloy

execute at @s run particle minecraft:happy_villager ~ ~0.7 ~ 0.25 0.15 0.25 0.02 12 force
execute at @s run playsound minecraft:block.note_block.chime player @a[distance=..12] ~ ~ ~ 0.8 1.2
kill @s
