execute if score @s goi_debug matches 0 run scoreboard players set @s goi_debug 1
execute if score @s goi_debug matches 1 run tellraw @s {"text":"[GOI DEBUG] Enabled","color":"green"}
execute if score @s goi_debug matches 1 run return 0
scoreboard players set @s goi_debug 0
tellraw @s {"text":"[GOI DEBUG] Disabled","color":"red"}