#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




$data modify storage dynamic_crafting:config values set value {block_conversion:$(block_conversion),crafting_table_gui:$(crafting_table_gui),crafter_gui:$(crafter_gui),crafting_orientation_indicator:$(crafting_orientation_indicator),item_sounds:$(item_sounds),item_count:$(item_count),result_glow:$(result_glow),item_animation:$(item_animation),result_flick:$(result_flick)}


	# GET MAX PER CHUNK AND CORRECT

scoreboard objectives add dynamic_crafting.values dummy

$scoreboard players set .max_per_chunk dynamic_crafting.values $(max_per_chunk)
execute if score .max_per_chunk dynamic_crafting.values matches 4097.. run scoreboard players set .max_per_chunk dynamic_crafting.values 4096
execute if score .max_per_chunk dynamic_crafting.values matches ..-1 run scoreboard players set .max_per_chunk dynamic_crafting.values 0
execute store result storage dynamic_crafting:config values.max_per_chunk int 1 run scoreboard players get .max_per_chunk dynamic_crafting.values

scoreboard players set .chunk_size dynamic_crafting.values 16


	# GET BLOCK DISTANCE TICK AND CORRECT


$scoreboard players set .block_tick_distance dynamic_crafting.values $(block_tick_distance)
execute if score .block_tick_distance dynamic_crafting.values matches ..0 run scoreboard players set .block_tick_distance dynamic_crafting.values 1
execute store result storage dynamic_crafting:config values.block_tick_distance int 1 run scoreboard players get .block_tick_distance dynamic_crafting.values
scoreboard players reset .block_tick_distance dynamic_crafting.values


	# SUCCESS MESSSAGE

tellraw @s ["<",{text:"Dynamic ",color:"#FFF000"},{text:"Crafting",color:"#FFAA00"},"> Config has been updated successfully"]