#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# CONFIG

scoreboard players enable @s dynamic_crafting.config
execute if score @s dynamic_crafting.config matches 1.. run function dynamic_crafting:config/show/init
execute if score @s dynamic_crafting.config matches 1.. run scoreboard players reset @s dynamic_crafting.config


	# RESET DETECTIONS

advancement revoke @s only dynamic_crafting:interact_slot
advancement revoke @s only dynamic_crafting:attack_slot

