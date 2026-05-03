#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# TRANSFER ITEM TO PLAYER

summon armor_stand ~ ~ ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,HasVisualFire:0b,Small:1b,Marker:1b,Invisible:1b,NoBasePlate:1b,Tags:["dynamic_crafting.slot.temp"]}
data modify entity @n[tag=dynamic_crafting.slot.temp] equipment.mainhand set from entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item

item replace entity @p[tag=dynamic_crafting.slot.interacted] weapon.mainhand from entity @n[tag=dynamic_crafting.slot.temp] weapon.mainhand

kill @n[tag=dynamic_crafting.slot.temp]


	# REMOVE ITEM

data remove entity @n[tag=dynamic_crafting.slot.visual,distance=0..0.125] item


	# APPLY COOLDOWN

function dynamic_crafting:slot/apply_cooldown


data remove entity @s interaction
data remove entity @s attack