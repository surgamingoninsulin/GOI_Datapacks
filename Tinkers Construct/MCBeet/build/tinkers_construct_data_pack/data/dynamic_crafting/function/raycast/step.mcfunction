#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




scoreboard players add @s dynamic_crafting.values 1

$execute unless block ^ ^ ^ minecraft:$(block) positioned ^ ^ ^0.01 if score @s dynamic_crafting.values < .raycast.max_range dynamic_crafting.values run function dynamic_crafting:raycast/step {block:$(block)}

$execute if block ^ ^ ^ minecraft:$(block) positioned ^ ^ ^0.01 run function dynamic_crafting:raycast/success {block:$(block)}