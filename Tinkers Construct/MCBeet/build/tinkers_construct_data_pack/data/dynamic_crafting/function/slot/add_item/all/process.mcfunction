#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute as @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] at @s run data modify entity @s item set from entity @p[tag=dynamic_crafting.slot.interacted] SelectedItem


	# REMOVE ITEMSTACK

item replace entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand with air


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown


data remove entity @s interaction
data remove entity @s attack