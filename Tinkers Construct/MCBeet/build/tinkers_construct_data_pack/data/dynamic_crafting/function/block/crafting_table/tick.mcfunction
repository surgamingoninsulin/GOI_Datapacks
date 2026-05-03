#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# SLOTS HITBOX & COOLDOWN

execute positioned ~ ~0.4 ~ as @e[type=interaction,distance=0..0.3,tag=dynamic_crafting.slot.hitbox] at @s run function dynamic_crafting:slot/tick


	# TICK & RECIPE DETECTION

execute if score @s dynamic_crafting.values matches 1.. run function dynamic_crafting:craft/update_slots

execute if score @s dynamic_crafting.values matches 1.. run scoreboard players remove @s dynamic_crafting.values 1

execute unless predicate dynamic_crafting:block/crafting_table run function dynamic_crafting:block/crafting_table/remove


	# VISUAL & HITBOX TICK

execute positioned ~ ~0.8 ~ as @n[type=interaction,distance=0..0.25,tag=dynamic_crafting.result.hitbox] at @s run function dynamic_crafting:craft/result/tick