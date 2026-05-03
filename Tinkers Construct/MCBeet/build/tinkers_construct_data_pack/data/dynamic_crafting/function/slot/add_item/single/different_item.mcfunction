#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# STORE BOTH ITEMS

data modify storage dynamic_crafting.temp.item_components current set from entity @s item
data modify storage dynamic_crafting.temp.item_components other set from entity @n[tag=dynamic_crafting.slot.interacted] SelectedItem


	# REMOVE COUNT (only check components)

data remove storage dynamic_crafting.temp.item_components current.count
data remove storage dynamic_crafting.temp.item_components other.count


	# RETURN COMPARISON (if data is modified => items where different)

return run data modify storage dynamic_crafting.temp.item_components current set from storage dynamic_crafting.temp.item_components other