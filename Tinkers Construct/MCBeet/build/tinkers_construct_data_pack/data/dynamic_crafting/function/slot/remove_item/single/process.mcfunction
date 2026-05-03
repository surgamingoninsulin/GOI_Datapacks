#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# REMOVE ONE TO ITEM COUNT

execute store result score .temp.item_count dynamic_crafting.values run data get entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item.count

scoreboard players remove .temp.item_count dynamic_crafting.values 1

execute store result entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item.count int 1 run scoreboard players get .temp.item_count dynamic_crafting.values


	# ADD ONE ITEM TO PLAYER

summon armor_stand ~ ~ ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,HasVisualFire:0b,Small:1b,Marker:1b,Invisible:1b,NoBasePlate:1b,Tags:["dynamic_crafting.slot.temp"]}
data modify entity @n[tag=dynamic_crafting.slot.temp] equipment.mainhand set from entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item
data modify entity @n[tag=dynamic_crafting.slot.temp] equipment.mainhand.count set value 1

item replace entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand from entity @n[tag=dynamic_crafting.slot.temp] weapon.mainhand

kill @n[tag=dynamic_crafting.slot.temp]


	# RESET SCORE & REMOVE ITEM IF COUNT IS 0

execute if score .temp.item_count dynamic_crafting.values matches 0 run data remove entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item

scoreboard players reset .temp.item_count dynamic_crafting.values


	# UPDATE COUNT

function dynamic_crafting:slot/display_count


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown


data remove entity @s interaction
data remove entity @s attack