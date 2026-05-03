#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# STORE ITEM IN ARMOR STAND

summon armor_stand ~ ~ ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,HasVisualFire:0b,Small:1b,Marker:1b,Invisible:1b,NoBasePlate:1b,Tags:["dynamic_crafting.slot.temp"]}
data modify entity @n[tag=dynamic_crafting.slot.temp] equipment.mainhand set from entity @s item
item modify entity @n[tag=dynamic_crafting.slot.temp] weapon.mainhand dynamic_crafting:add_1_item


	# STORE SECOND ITEM COUNT

data modify storage dynamic_crafting.temp.item_count max set from entity @n[tag=dynamic_crafting.slot.temp] equipment.mainhand.count


	# KILL ARMOR STAND

kill @n[tag=dynamic_crafting.slot.temp]


	# STORE FIRST ITEM COUNT

data modify storage dynamic_crafting.temp.item_count current set from entity @s item.count


	# TRANSFORM FIRST ITEM COUNT & SECOND ITEM COUNT INTO SCORE

execute store result score .temp.current dynamic_crafting.values run data get storage dynamic_crafting.temp.item_count current
execute store result score .temp.max dynamic_crafting.values run data get storage dynamic_crafting.temp.item_count max


	# DETECT & RETURN COMPARISON (if first count is less than second => count is still under max stack size)

execute if score .temp.current dynamic_crafting.values < .temp.max dynamic_crafting.values run return 0
return 1