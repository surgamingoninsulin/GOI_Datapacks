#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




scoreboard players set .temp.count_in_chunk dynamic_crafting.values 0
$execute positioned $(x) $(y) $(z) align xyz as @e[type=marker,dx=15,dy=15,dz=15,tag=dynamic_crafting.block.crafting_table.tick] run scoreboard players add .temp.count_in_chunk dynamic_crafting.values 1