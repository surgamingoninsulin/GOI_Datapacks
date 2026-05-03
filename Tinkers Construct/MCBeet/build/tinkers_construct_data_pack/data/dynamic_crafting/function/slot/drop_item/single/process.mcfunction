#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# REMOVE ONE TO ITEM COUNT

execute store result score .temp.item_count dynamic_crafting.values run data get entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item.count

scoreboard players remove .temp.item_count dynamic_crafting.values 1

execute store result entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item.count int 1 run scoreboard players get .temp.item_count dynamic_crafting.values


	# SUMMON ONE ITEM

loot spawn ~ ~ ~ loot dynamic_crafting:drop
data modify entity @n[type=item,nbt={Age:0s}] Item set from entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item
data modify entity @n[type=item,nbt={Age:0s}] Item.count set value 1
data modify entity @n[type=item,nbt={Age:0s}] PickupDelay set value 1


	# RESET SCORE & REMOVE ITEM IF COUNT IS 0

execute if score .temp.item_count dynamic_crafting.values matches 0 run data remove entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item

scoreboard players reset .temp.item_count dynamic_crafting.values


	# UPDATE COUNT

function dynamic_crafting:slot/display_count


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown


data remove entity @s interaction
data remove entity @s attack