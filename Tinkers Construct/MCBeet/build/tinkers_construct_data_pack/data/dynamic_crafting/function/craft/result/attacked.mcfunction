#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




scoreboard players add @n[type=item_display,distance=0..0.25,tag=dynamic_crafting.result.visual,scores={dynamic_crafting.values=..25}] dynamic_crafting.values 15

execute if data storage dynamic_crafting:config {values:{item_sounds:1}} run playsound minecraft:entity.item_frame.rotate_item block @a ~ ~ ~ 0.75 0.5