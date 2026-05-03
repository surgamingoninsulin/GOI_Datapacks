#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute as @e[type=interaction,tag=dynamic_crafting.slot.hitbox,distance=0..0.5] at @s if data entity @n[type=item_display,tag=dynamic_crafting.slot.visual,distance=0..0.125] item run function dynamic_crafting:slot/drop_item/all/process
kill @e[type=interaction,tag=dynamic_crafting.slot.hitbox,distance=0..0.5]
kill @e[type=item_display,tag=dynamic_crafting.slot.visual,distance=0..0.5]
execute positioned ~ ~0.11 ~ run kill @e[type=text_display,tag=dynamic_crafting.slot.count,distance=0..0.5]
execute in dynamic_crafting:crafters run setblock ~ ~ ~ air
execute in dynamic_crafting:crafters run kill @e[type=item,distance=0..1]

execute positioned ~ ~0.8 ~ as @n[type=interaction,tag=dynamic_crafting.result.hitbox,distance=0..0.125] at @s run function dynamic_crafting:craft/result/remove

execute positioned ~ ~0.4 ~ run kill @n[type=text_display,tag=dynamic_crafting.direction.indicator,distance=0..0.25]


kill @s

execute in dynamic_crafting:crafters run forceload remove ~ ~