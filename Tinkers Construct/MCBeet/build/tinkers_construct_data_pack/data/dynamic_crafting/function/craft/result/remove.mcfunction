#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute positioned ~ ~0.15 ~ run kill @n[tag=dynamic_crafting.result.visual,distance=0..0.125]
execute positioned ~ ~0.15 ~ run kill @n[tag=dynamic_crafting.result.count,distance=0..0.125]
execute positioned ~ ~0.15 ~ run kill @n[tag=dynamic_crafting.result.glow,distance=0..0.125]

kill @s