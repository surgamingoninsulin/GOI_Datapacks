scoreboard players set #sf.handled sf.state 1

execute unless block ~ ~-1 ~ minecraft:crafting_table run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: crafting table must be under the fence.","color":"red"}]
execute unless block ~ ~1 ~ minecraft:dropper run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: dropper must be above the fence.","color":"red"}]
execute unless block ~ ~-1 ~ minecraft:crafting_table run return 0
execute unless block ~ ~1 ~ minecraft:dropper run return 0

execute as @s[y_rotation=-45..45] unless block ~ ~1 ~ minecraft:dropper[facing=north] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=45..135] unless block ~ ~1 ~ minecraft:dropper[facing=east] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=-135..-45] unless block ~ ~1 ~ minecraft:dropper[facing=west] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=135..180] unless block ~ ~1 ~ minecraft:dropper[facing=south] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: dropper must face the player.","color":"red"}]
execute as @s[y_rotation=-180..-135] unless block ~ ~1 ~ minecraft:dropper[facing=south] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table invalid: dropper must face the player.","color":"red"}]

execute as @s[y_rotation=-45..45] unless block ~ ~1 ~ minecraft:dropper[facing=north] run return 0
execute as @s[y_rotation=45..135] unless block ~ ~1 ~ minecraft:dropper[facing=east] run return 0
execute as @s[y_rotation=-135..-45] unless block ~ ~1 ~ minecraft:dropper[facing=west] run return 0
execute as @s[y_rotation=135..180] unless block ~ ~1 ~ minecraft:dropper[facing=south] run return 0
execute as @s[y_rotation=-180..-135] unless block ~ ~1 ~ minecraft:dropper[facing=south] run return 0

execute positioned ~ ~1 ~ run function slimefun:machine/advanced_crafter/process_dropper
