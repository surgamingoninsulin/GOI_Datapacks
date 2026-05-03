#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




tellraw @p[advancements={dynamic_crafting:place_crafting_table=true}] "There are too many crafting tables in this area"

execute if entity @p[advancements={dynamic_crafting:place_crafting_table=true},gamemode=!creative] run setblock ~ ~ ~ air destroy
execute if entity @p[advancements={dynamic_crafting:place_crafting_table=true},gamemode=creative] run setblock ~ ~ ~ air

kill @e[tag=dynamic_crafting.get_rot.temp]

data remove storage dynamic_crafting:convert_pos.temp pos
scoreboard players reset .temp.pos_x dynamic_crafting.values
scoreboard players reset .temp.pos_y dynamic_crafting.values
scoreboard players reset .temp.pos_z dynamic_crafting.values
scoreboard players reset .temp.count_in_chunk dynamic_crafting.values