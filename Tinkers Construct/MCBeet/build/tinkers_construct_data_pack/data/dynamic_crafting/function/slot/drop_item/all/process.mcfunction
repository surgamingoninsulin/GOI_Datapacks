#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# SUMMON ITEM/S

loot spawn ~ ~ ~ loot dynamic_crafting:drop
data modify entity @n[type=item,nbt={Age:0s}] Item set from entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item
data modify entity @n[type=item,nbt={Age:0s}] PickupDelay set value 1


	# REMOVE ITEM

data remove entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown


data remove entity @s interaction
data remove entity @s attack