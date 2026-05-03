#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# INIT

summon marker ~ ~ ~ {Tags:["dynamic_crafting.get_rot.temp"]}
execute align xyz run summon marker ~0.5 ~0.5 ~0.5 {Tags:["dynamic_crafting.get_pos.temp"]}


	# CHECK VALIDITY

execute store result score .temp.pos_x dynamic_crafting.values run data get entity @n[type=marker,tag=dynamic_crafting.get_pos.temp,distance=0..1] Pos[0]
execute store result score .temp.pos_y dynamic_crafting.values run data get entity @n[type=marker,tag=dynamic_crafting.get_pos.temp,distance=0..1] Pos[1]
execute store result score .temp.pos_z dynamic_crafting.values run data get entity @n[type=marker,tag=dynamic_crafting.get_pos.temp,distance=0..1] Pos[2]

kill @e[tag=dynamic_crafting.get_pos.temp]

scoreboard players operation .temp.pos_x dynamic_crafting.values /= .chunk_size dynamic_crafting.values
scoreboard players operation .temp.pos_y dynamic_crafting.values /= .chunk_size dynamic_crafting.values
scoreboard players operation .temp.pos_z dynamic_crafting.values /= .chunk_size dynamic_crafting.values

execute store result storage dynamic_crafting:convert_pos.temp pos.x int 16 run scoreboard players get .temp.pos_x dynamic_crafting.values
execute store result storage dynamic_crafting:convert_pos.temp pos.y int 16 run scoreboard players get .temp.pos_y dynamic_crafting.values
execute store result storage dynamic_crafting:convert_pos.temp pos.z int 16 run scoreboard players get .temp.pos_z dynamic_crafting.values

function dynamic_crafting:block/crafting_table/count_in_chunk with storage dynamic_crafting:convert_pos.temp pos
execute if score .temp.count_in_chunk dynamic_crafting.values >= .max_per_chunk dynamic_crafting.values run return run function dynamic_crafting:block/crafting_table/too_many_in_chunk

data remove storage dynamic_crafting:convert_pos.temp pos
scoreboard players reset .temp.pos_x dynamic_crafting.values
scoreboard players reset .temp.pos_y dynamic_crafting.values
scoreboard players reset .temp.pos_z dynamic_crafting.values
scoreboard players reset .temp.count_in_chunk dynamic_crafting.values


	# PROCESS

data modify entity @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2] Rotation[0] set from entity @s Rotation[0]
execute as @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2] at @s run tp @s ^ ^ ^1
rotate @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2] facing entity @s

execute if entity @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2,y_rotation=-45..44] align xyz positioned ~0.5 ~ ~0.5 rotated 180 0 positioned ^-0.5 ^ ^-0.5 run function dynamic_crafting:block/crafting_table/create_slots {rot:180}
execute if entity @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2,y_rotation=45..134] align xyz positioned ~0.5 ~ ~0.5 rotated -90 0 positioned ^-0.5 ^ ^-0.5 run function dynamic_crafting:block/crafting_table/create_slots {rot:-90}
execute if entity @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2,y_rotation=135..224] align xyz positioned ~0.5 ~ ~0.5 rotated 0 0 positioned ^-0.5 ^ ^-0.5 run function dynamic_crafting:block/crafting_table/create_slots {rot:0}
execute if entity @n[type=marker,tag=dynamic_crafting.get_rot.temp,distance=0..2,y_rotation=225..-44] align xyz positioned ~0.5 ~ ~0.5 rotated 90 0 positioned ^-0.5 ^ ^-0.5 run function dynamic_crafting:block/crafting_table/create_slots {rot:90}

kill @e[tag=dynamic_crafting.get_rot.temp]