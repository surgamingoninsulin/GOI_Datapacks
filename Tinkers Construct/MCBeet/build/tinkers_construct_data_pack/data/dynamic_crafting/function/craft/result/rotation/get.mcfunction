#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute store result storage dynamic_crafting:temp.result.rot rot float 2 run scoreboard players get @s dynamic_crafting.values

function dynamic_crafting:craft/result/rotation/apply with storage dynamic_crafting:temp.result.rot

data remove storage dynamic_crafting:temp.result.rot rot
scoreboard players remove @s dynamic_crafting.values 1