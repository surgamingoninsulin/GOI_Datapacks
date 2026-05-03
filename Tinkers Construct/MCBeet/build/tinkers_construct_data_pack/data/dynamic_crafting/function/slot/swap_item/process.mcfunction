#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# STORE SLOT ITEM IN ARMOR STAND

summon armor_stand ~ ~ ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,HasVisualFire:0b,Small:1b,Marker:1b,Invisible:1b,NoBasePlate:1b,Tags:["dynamic_crafting.slot.temp"]}
data modify entity @n[tag=dynamic_crafting.slot.temp] equipment.mainhand set from entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item


	# PUT SELECTED ITEM IN SLOT

data modify entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item set from entity @p[tag=dynamic_crafting.slot.interacted] SelectedItem


	# PUT SLOT ITEM IN SELECTED ITEM OF PLAYER

item replace entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand from entity @n[tag=dynamic_crafting.slot.temp] weapon.mainhand


	# KILL & APPLY COOLDOWN

kill @n[tag=dynamic_crafting.slot.temp]

function dynamic_crafting:slot/apply_cooldown


data remove entity @s interaction
data remove entity @s attack