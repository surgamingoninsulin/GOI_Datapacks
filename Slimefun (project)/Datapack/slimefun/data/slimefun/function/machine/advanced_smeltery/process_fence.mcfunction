scoreboard players set #sf.handled sf.state 1

execute unless block ~1 ~ ~ minecraft:iron_bars run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: missing east iron bars.","color":"red"}]
execute unless block ~-1 ~ ~ minecraft:iron_bars run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: missing west iron bars.","color":"red"}]
execute unless block ~ ~-1 ~ minecraft:dropper run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: dropper must be below the fence.","color":"red"}]
execute unless block ~1 ~-1 ~ minecraft:nether_bricks run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: missing east nether bricks.","color":"red"}]
execute unless block ~-1 ~-1 ~ minecraft:nether_bricks run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: missing west nether bricks.","color":"red"}]
execute unless block ~ ~-2 ~ minecraft:fire run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: fire must be under the dropper.","color":"red"}]
execute unless block ~ ~-3 ~ minecraft:netherrack run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: netherrack must be below the fire.","color":"red"}]

execute unless block ~1 ~ ~ minecraft:iron_bars run return 0
execute unless block ~-1 ~ ~ minecraft:iron_bars run return 0
execute unless block ~ ~-1 ~ minecraft:dropper run return 0
execute unless block ~1 ~-1 ~ minecraft:nether_bricks run return 0
execute unless block ~-1 ~-1 ~ minecraft:nether_bricks run return 0
execute unless block ~1 ~-2 ~ minecraft:air run return 0
execute unless block ~-1 ~-2 ~ minecraft:air run return 0
execute unless block ~ ~-2 ~ minecraft:fire run return 0
execute unless block ~1 ~-3 ~ minecraft:air run return 0
execute unless block ~-1 ~-3 ~ minecraft:air run return 0
execute unless block ~ ~-3 ~ minecraft:netherrack run return 0

execute as @s[y_rotation=-45..45] unless block ~ ~-1 ~ minecraft:dropper[facing=north] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=45..135] unless block ~ ~-1 ~ minecraft:dropper[facing=east] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=-135..-45] unless block ~ ~-1 ~ minecraft:dropper[facing=west] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=135..180] unless block ~ ~-1 ~ minecraft:dropper[facing=south] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=-180..-135] unless block ~ ~-1 ~ minecraft:dropper[facing=south] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace invalid: dropper must face the player.","color":"red"}]

execute as @s[y_rotation=-45..45] unless block ~ ~-1 ~ minecraft:dropper[facing=north] run return 0
execute as @s[y_rotation=45..135] unless block ~ ~-1 ~ minecraft:dropper[facing=east] run return 0
execute as @s[y_rotation=-135..-45] unless block ~ ~-1 ~ minecraft:dropper[facing=west] run return 0
execute as @s[y_rotation=135..180] unless block ~ ~-1 ~ minecraft:dropper[facing=south] run return 0
execute as @s[y_rotation=-180..-135] unless block ~ ~-1 ~ minecraft:dropper[facing=south] run return 0

execute positioned ~ ~-1 ~ run function slimefun:machine/advanced_smeltery/process_dropper
