#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute if score @s dynamic_crafting.values matches 1.. run scoreboard players remove @s dynamic_crafting.values 1

execute if score @s dynamic_crafting.values matches ..0 if data entity @s interaction run function dynamic_crafting:slot/interacted
execute if score @s dynamic_crafting.values matches ..0 if data entity @s attack run function dynamic_crafting:slot/attacked