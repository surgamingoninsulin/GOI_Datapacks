execute unless data block ~ ~ ~ Items[{Slot:4b}] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Craft failed: place a recipe item in dropper center slot (4).","color":"red"}]
execute unless data block ~ ~ ~ Items[{Slot:4b}] run return 0

scoreboard players set #sf.out sf.state 0
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:iron_ingot"}] run scoreboard players set #sf.out sf.state 101
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:smooth_stone"}] run scoreboard players set #sf.out sf.state 102
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:paper"}] run scoreboard players set #sf.out sf.state 103
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:gold_nugget"}] run scoreboard players set #sf.out sf.state 104
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:flint"}] run scoreboard players set #sf.out sf.state 105
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:quartz"}] run scoreboard players set #sf.out sf.state 106

execute if score #sf.out sf.state matches 0 run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Craft failed: unknown Advanced Crafting Table recipe token.","color":"red"}]
execute if score #sf.out sf.state matches 0 run return 0

function slimefun:machine/dropper_consume_slot4_one
function slimefun:machine/output/dispatch
tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafting Table crafted successfully.","color":"green"}]
