#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




data modify storage dynamic_crafting:config values set value {block_conversion:1,block_tick_distance:32,max_per_chunk:16,crafting_table_gui:0,crafter_gui:0,crafting_orientation_indicator:1,item_sounds:1,item_count:1,result_glow:1,item_animation:1,result_flick:1}

execute store result score .max_per_chunk dynamic_crafting.values run data get storage dynamic_crafting:config values.max_per_chunk
scoreboard players set .chunk_size dynamic_crafting.values 16

tellraw @s ["<",{text:"Dynamic ",color:"#FFF000"},{text:"Crafting",color:"#FFAA00"},"> Config has been reset to default settings"]

function dynamic_crafting:config/show/init