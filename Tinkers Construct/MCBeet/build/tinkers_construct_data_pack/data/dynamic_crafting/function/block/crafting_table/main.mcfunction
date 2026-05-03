#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




$execute if entity @a[gamemode=!spectator,distance=0..$(block_tick_distance)] run function dynamic_crafting:block/crafting_table/tick