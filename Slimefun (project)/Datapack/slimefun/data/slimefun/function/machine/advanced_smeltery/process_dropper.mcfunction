execute unless data block ~ ~ ~ Items[{Slot:4b}] run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Craft failed: place a recipe item in dropper center slot (4).","color":"red"}]
execute unless data block ~ ~ ~ Items[{Slot:4b}] run return 0

scoreboard players set #sf.out sf.state 0
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:sand"}] run scoreboard players set #sf.out sf.state 201
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:copper_ingot"}] run scoreboard players set #sf.out sf.state 202
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:gold_ingot"}] run scoreboard players set #sf.out sf.state 203
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:blaze_powder"}] run scoreboard players set #sf.out sf.state 204
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:magma_cream"}] run scoreboard players set #sf.out sf.state 205
execute if data block ~ ~ ~ Items[{Slot:4b,id:"minecraft:nether_brick"}] run scoreboard players set #sf.out sf.state 206

execute if score #sf.out sf.state matches 0 run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Craft failed: unknown Advanced Furnace recipe token.","color":"red"}]
execute if score #sf.out sf.state matches 0 run return 0

function slimefun:machine/dropper_consume_slot4_one
function slimefun:machine/output/dispatch
tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Furnace crafted successfully.","color":"green"}]
