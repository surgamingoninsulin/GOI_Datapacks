####################
# Creates the extra output items that are needed
####################

# Remove the required number of ingredients from allowed slots only.
execute store result score @s smithed.data run data get block ~ ~ ~ Items[{Slot: 11b}].count
scoreboard players operation @s smithed.data -= $temp2 smithed.data
item modify block ~ ~ ~ container.11 smithed.crafter:v0.9.0/set_count_from_score

execute store result score @s smithed.data run data get block ~ ~ ~ Items[{Slot: 13b}].count
scoreboard players operation @s smithed.data -= $temp2 smithed.data
item modify block ~ ~ ~ container.13 smithed.crafter:v0.9.0/set_count_from_score

# $temp2 now stores how many extra outputs are needed.
function smithed.crafter:v0.9.0/block/table/crafting/input/read_barrel
data modify storage smithed.crafter:main root.temp.item set from block ~ ~ ~ Items[{Slot: 16b}]
data remove block ~ ~ ~ Items[{Slot: 16b}]

execute as @p[distance=..12, tag=smithed.inside_crafter, tag=smithed.shift_clicked] at @s run function smithed.crafter:v0.9.0/block/table/crafting/output/shift_click/spawn_extra_items
function smithed.crafter:v0.9.0/block/table/crafting/input/read_barrel
tag @s remove smithed.crafter.assembled_output
data modify entity @s equipment.head.components."minecraft:custom_data".smithed.stored_output set value {Slot: 16b}
data modify entity @s equipment.head.components."minecraft:custom_data".smithed.stored_barrel_data set from block ~ ~ ~ Items