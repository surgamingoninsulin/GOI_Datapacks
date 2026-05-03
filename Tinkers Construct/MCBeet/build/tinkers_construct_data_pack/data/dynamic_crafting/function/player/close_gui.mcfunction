#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




summon marker ~ ~ ~ {Tags:["dynamic_crafting.tp_back"]}

tp @n[tag=dynamic_crafting.tp_back] ~ ~ ~ ~ ~
execute in dynamic_crafting:crafters run tp @s ~ ~ ~
tp @s @n[tag=dynamic_crafting.tp_back]

kill @e[tag=dynamic_crafting.tp_back]

$title @s actionbar "$(message)"