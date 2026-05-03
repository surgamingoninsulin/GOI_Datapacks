#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# RESET TAGS & TARGET NEW

tag @a[tag=dynamic_crafting.slot.interacted] remove dynamic_crafting.slot.interacted
tag @p[advancements={dynamic_crafting:interact_slot=true}] add dynamic_crafting.slot.interacted


	# SOUNDS

execute if data storage dynamic_crafting:config {values:{item_sounds:1}} if items entity @p[tag=dynamic_crafting.slot.interacted,predicate=!dynamic_crafting:player/sneaking] weapon.mainhand * run playsound minecraft:entity.item_frame.add_item block @a ~ ~ ~ 0.2 0.75


	# ADDING ITEM/S

execute if items entity @p[tag=dynamic_crafting.slot.interacted,predicate=!dynamic_crafting:player/sneaking] weapon.mainhand * run return run function dynamic_crafting:slot/add_item/single/process

execute if items entity @p[tag=dynamic_crafting.slot.interacted,predicate=dynamic_crafting:player/sneaking] weapon.mainhand * unless data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run return run function dynamic_crafting:slot/add_item/all/process


	# REMOVING ITEM/S

execute unless items entity @p[tag=dynamic_crafting.slot.interacted,predicate=!dynamic_crafting:player/sneaking] weapon.mainhand * if data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run return run function dynamic_crafting:slot/remove_item/single/process

execute unless items entity @p[tag=dynamic_crafting.slot.interacted,predicate=dynamic_crafting:player/sneaking] weapon.mainhand * if data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run return run function dynamic_crafting:slot/remove_item/all/process


	# SWAPPING ITEM/S

execute if items entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand * if data entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item run return run function dynamic_crafting:slot/swap_item/process


	# RESET INTERACTION

data remove entity @s interaction