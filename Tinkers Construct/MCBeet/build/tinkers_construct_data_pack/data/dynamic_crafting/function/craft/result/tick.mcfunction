#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute positioned ~ ~0.2 ~ as @n[type=item_display,distance=0..0.2,tag=dynamic_crafting.result.visual] at @s run function dynamic_crafting:craft/result/rotation/tick

execute if data storage dynamic_crafting:config {values:{result_flick:1}} if data entity @s attack positioned ~ ~0.2 ~ run function dynamic_crafting:craft/result/attacked
data remove entity @s attack

execute if data entity @s interaction run function dynamic_crafting:craft/result/interacted