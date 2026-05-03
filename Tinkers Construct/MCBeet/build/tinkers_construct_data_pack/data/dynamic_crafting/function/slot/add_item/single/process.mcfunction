#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# CHECK IF ITEM IS SAME & ADD

execute as @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] at @s if data entity @s item unless function dynamic_crafting:slot/add_item/single/under_max_stack_size unless function dynamic_crafting:slot/add_item/single/different_item run function dynamic_crafting:slot/add_item/single/more


	# RESET VALUES

data remove storage dynamic_crafting.temp.item_components current
data remove storage dynamic_crafting.temp.item_components other

data remove storage dynamic_crafting.temp.item_count current 
data remove storage dynamic_crafting.temp.item_count max

scoreboard players reset .temp.current dynamic_crafting.values
scoreboard players reset .temp.max dynamic_crafting.values


	# CHECK IF SLOT IS EMPTY THEN ADD FIRST

execute as @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] at @s unless data entity @s item run function dynamic_crafting:slot/add_item/single/first


	# RESET DATAS

data remove entity @s interaction
data remove entity @s attack