#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# REMOVE INGREDIENTS

execute positioned ~ ~-0.45 ~ as @e[tag=dynamic_crafting.slot.visual,distance=0..0.3] at @s if data entity @s item run function dynamic_crafting:slot/clear_1_item


	# PREPARE RESULT ITEM

loot spawn ~ ~ ~ loot dynamic_crafting:drop
tag @e[type=item,limit=1,sort=arbitrary,nbt={Age:0s},distance=0..0.25] add dynamic_crafting.result


	# SET CORRECT RESULT

data modify entity @n[tag=dynamic_crafting.result] Item set from entity @n[tag=dynamic_crafting.result.visual,distance=0..0.25] item
data modify entity @n[tag=dynamic_crafting.result] PickupDelay set value 4


	# CHECK FOR REMAINDERS

execute if data entity @n[tag=dynamic_crafting.result.visual,distance=0..0.25] data."dynamic_crafting:remainders"[] run function dynamic_crafting:craft/remainder/spawn


	# KILL RESULT VISUAL & HITBOX & GLOW & COUNT

function dynamic_crafting:craft/result/remove

execute positioned ~ ~-0.8 ~ run scoreboard players set @n[distance=0..0.25,tag=dynamic_crafting.block.crafting_table.tick] dynamic_crafting.values 7