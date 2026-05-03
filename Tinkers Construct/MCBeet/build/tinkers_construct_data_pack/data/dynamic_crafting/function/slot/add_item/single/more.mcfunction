#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# ADD ONE TO ITEM COUNT

scoreboard players set .temp.item_count dynamic_crafting.values 1
execute store result score .temp.item_count dynamic_crafting.values run data get entity @s item.count

scoreboard players add .temp.item_count dynamic_crafting.values 1

execute store result entity @s item.count int 1 run scoreboard players get .temp.item_count dynamic_crafting.values

scoreboard players reset .temp.item_count dynamic_crafting.values


	# UPDATE COUNT AND REMOVE ONE ITEM FROM PLAYER

item modify entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand dynamic_crafting:remove_1_item

function dynamic_crafting:slot/display_count


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown