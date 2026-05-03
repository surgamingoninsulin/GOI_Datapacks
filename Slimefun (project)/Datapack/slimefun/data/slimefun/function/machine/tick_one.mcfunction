execute if score @s sf.state matches 101..106 unless block ~ ~-1 ~ minecraft:crafting_table run function slimefun:machine/abort_no_controller
execute if score @s sf.state matches 201..206 unless block ~ ~-1 ~ minecraft:blast_furnace run function slimefun:machine/abort_no_controller

execute if score @s sf.timer matches 1.. run scoreboard players remove @s sf.timer 1
execute if score @s sf.timer matches ..0 run function slimefun:machine/complete
