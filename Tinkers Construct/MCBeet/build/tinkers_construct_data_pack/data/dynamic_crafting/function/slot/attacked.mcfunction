#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# RESET TAGS & TARGET NEW

tag @a[tag=dynamic_crafting.slot.attacked] remove dynamic_crafting.slot.attacked
tag @p[advancements={dynamic_crafting:attack_slot=true}] add dynamic_crafting.slot.attacked


	# SOUNDS

execute if data storage dynamic_crafting:config {values:{item_sounds:1}} if data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run playsound minecraft:entity.item_frame.remove_item block @a ~ ~ ~ 0.2 0.75


	# DROPPING ITEM/S

execute if data entity @s[scores={dynamic_crafting.values=..0}] attack if entity @p[tag=dynamic_crafting.slot.attacked,predicate=!dynamic_crafting:player/sneaking] if data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run function dynamic_crafting:slot/drop_item/single/process

execute if data entity @s[scores={dynamic_crafting.values=..0}] attack if entity @p[tag=dynamic_crafting.slot.attacked,predicate=dynamic_crafting:player/sneaking] if data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run function dynamic_crafting:slot/drop_item/all/process


	# RESET INTERACTION

data remove entity @s attack