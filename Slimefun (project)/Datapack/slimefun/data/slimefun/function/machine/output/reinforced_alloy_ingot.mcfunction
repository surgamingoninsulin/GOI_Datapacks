execute if block ~ ~ ~ minecraft:dropper[facing=north] if block ~ ~ ~-1 #slimefun:output_chests run loot insert ~ ~ ~-1 loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=south] if block ~ ~ ~1 #slimefun:output_chests run loot insert ~ ~ ~1 loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=west] if block ~-1 ~ ~ #slimefun:output_chests run loot insert ~-1 ~ ~ loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=east] if block ~1 ~ ~ #slimefun:output_chests run loot insert ~1 ~ ~ loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=north] unless block ~ ~ ~-1 #slimefun:output_chests run loot insert ~ ~ ~ loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=south] unless block ~ ~ ~1 #slimefun:output_chests run loot insert ~ ~ ~ loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=west] unless block ~-1 ~ ~ #slimefun:output_chests run loot insert ~ ~ ~ loot slimefun:items/reinforced_alloy_ingot
execute if block ~ ~ ~ minecraft:dropper[facing=east] unless block ~1 ~ ~ #slimefun:output_chests run loot insert ~ ~ ~ loot slimefun:items/reinforced_alloy_ingot
playsound minecraft:block.dropper.dispense player @a[distance=..12] ~ ~ ~ 0.8 1
particle minecraft:smoke ~ ~0.5 ~ 0.1 0.1 0.1 0 5 force
