#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




function dynamic_crafting:craft/process


	# SOUNDS

execute if data storage dynamic_crafting:config {values:{item_sounds:1}} run playsound minecraft:entity.item_frame.remove_item block @a ~ ~ ~ 0.75 0.75
execute if data storage dynamic_crafting:config {values:{item_sounds:1}} run playsound minecraft:item.bundle.remove_one block @a ~ ~ ~ 0.5 1