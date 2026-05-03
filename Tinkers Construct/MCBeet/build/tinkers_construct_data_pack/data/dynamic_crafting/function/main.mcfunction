#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# VISUAL ENTITIES INIT EFFECT

execute as @e[type=item_display,tag=dynamic_crafting.init,tag=dynamic_crafting.result.visual] at @s run data merge entity @s {start_interpolation:-1,interpolation_duration:7,transformation:{scale:[0.275f,0.275f,0.275f]}}
execute if data storage dynamic_crafting:config {values:{item_animation:0}} as @e[type=item_display,tag=dynamic_crafting.init,tag=dynamic_crafting.result.visual] at @s run data modify entity @s interpolation_duration set value 0
tag @e[type=item_display,tag=dynamic_crafting.result.visual] remove dynamic_crafting.init

execute as @e[type=text_display,tag=dynamic_crafting.init,tag=dynamic_crafting.result.count] at @s run data merge entity @s {start_interpolation:-1,interpolation_duration:7,transformation:{scale:[0.5f,0.5f,0.5f],translation:[0f,-0.350f,0f]}}
execute if data storage dynamic_crafting:config {values:{item_animation:0}} as @e[type=text_display,tag=dynamic_crafting.init,tag=dynamic_crafting.result.count] at @s run data modify entity @s interpolation_duration set value 0
tag @e[type=text_display,tag=dynamic_crafting.result.count] remove dynamic_crafting.init

execute as @e[type=text_display,tag=dynamic_crafting.init,tag=dynamic_crafting.result.glow] at @s run data merge entity @s {start_interpolation:-1,interpolation_duration:7,transformation:{translation:[-0.125f,-0.65f,-0.15f],scale:[4.5f,4.5f,4.5f]}}
execute if data storage dynamic_crafting:config {values:{item_animation:0}} as @e[type=text_display,tag=dynamic_crafting.init,tag=dynamic_crafting.result.glow] at @s run data modify entity @s interpolation_duration set value 0
tag @e[type=text_display,tag=dynamic_crafting.result.glow] remove dynamic_crafting.init

execute as @e[type=text_display,tag=dynamic_crafting.init,tag=dynamic_crafting.slot.count] at @s run data merge entity @s {start_interpolation:-1,interpolation_duration:2,transformation:{scale:[0.2f,0.2f,0.2f],translation:[0f,-0.025f,0f]}}
execute if data storage dynamic_crafting:config {values:{item_animation:0}} as @e[type=text_display,tag=dynamic_crafting.init,tag=dynamic_crafting.slot.count] at @s run data modify entity @s interpolation_duration set value 0
tag @e[type=text_display,tag=dynamic_crafting.slot.count] remove dynamic_crafting.init


	# CRAFTING TABLES TICK

execute as @e[type=marker,tag=dynamic_crafting.block.crafting_table.tick] at @s run function dynamic_crafting:block/crafting_table/main with storage dynamic_crafting:config values


	# PLAYERS TICK

execute as @a[gamemode=!spectator] at @s run function dynamic_crafting:player/tick_around


	# CRAFTERS DIMENSION

execute in dynamic_crafting:crafters run kill @e[type=item,distance=0..]