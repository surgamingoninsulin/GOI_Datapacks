#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




data modify entity @s item set from entity @p[tag=dynamic_crafting.slot.interacted] SelectedItem
data modify entity @s item.count set value 1


	# REMOVE ONE ITEM

item modify entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand dynamic_crafting:remove_1_item


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown