#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# STORE SLOTS ITEMS IN STORAGE

data remove block ~ ~ ~ Items
data merge storage dynamic_crafting:temp {Items:[]}

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.0,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.0,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 0

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.1,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.1,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 1

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.2,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.2,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 2

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.3,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.3,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 3

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.4,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.4,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 4

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.5,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.5,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 5

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.6,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.6,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 6

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.7,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.7,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 7

data modify storage dynamic_crafting:temp Items append from entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.8,distance=0..0.5] item
execute if data entity @n[tag=dynamic_crafting.slot.visual,tag=dynamic_crafting.slot.8,distance=0..0.5] item run data modify storage dynamic_crafting:temp Items[-1].Slot set value 8


	# PREPARE CRAFTER IN DIMENSION & INSERT INGREDIENTS

execute in dynamic_crafting:crafters run forceload add ~ ~

execute in dynamic_crafting:crafters run setblock ~ ~ ~ crafter[orientation=up_north]
execute in dynamic_crafting:crafters run data modify block ~ ~ ~ Items set from storage dynamic_crafting:temp Items


	# TRIGGER CRAFT & GET RESULTS

execute in dynamic_crafting:crafters run setblock ~ ~1 ~ minecraft:redstone_block
execute in dynamic_crafting:crafters run setblock ~ ~-1 ~ minecraft:redstone_block

execute in dynamic_crafting:crafters positioned ~ ~1 ~ as @e[type=item,distance=0..1,nbt={Age:1s}] at @s run data remove entity @s Motion
execute in dynamic_crafting:crafters positioned ~ ~1 ~ if entity @e[type=item,distance=0..1,nbt={Age:1s}] positioned ~ ~-1 ~ run tag @s add dynamic_crafting.able_to_craft
execute if entity @s[tag=dynamic_crafting.able_to_craft] positioned ~ ~0.85 ~ unless entity @e[tag=dynamic_crafting.result.hitbox,distance=0..0.25] positioned ~ ~-0.85 ~ run function dynamic_crafting:craft/result/spawn
execute if entity @s[tag=dynamic_crafting.able_to_craft] run scoreboard players set @s dynamic_crafting.values 0
execute if entity @s[tag=dynamic_crafting.able_to_craft] in dynamic_crafting:crafters run setblock ~ ~ ~ air
tag @s remove dynamic_crafting.able_to_craft

execute in dynamic_crafting:crafters run setblock ~ ~1 ~ minecraft:air
execute in dynamic_crafting:crafters run setblock ~ ~-1 ~ minecraft:air

data remove storage dynamic_crafting:temp Items