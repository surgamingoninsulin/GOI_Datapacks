#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# REMOVE PREVIOUS

#execute as @e[tag=dynamic_crafting.result.hitbox,distance=0..0.25] at @s run function dynamic_crafting:craft/result/remove


	# SPAWN NEW

summon item_display ~ ~1 ~ {Rotation:[0F,90F],Tags:["dynamic_crafting.result.visual","dynamic_crafting.init"],teleport_duration:1,item_display:"none",transformation:[0.0011f,0f,0f,0f,0f,0f,0.0011f,0f,0f,-0.0011f,0f,0f,0f,0f,0f,1f],view_range:0.2}

summon interaction ~ ~0.85 ~ {Rotation:[0F,90F],Tags:["dynamic_crafting.result.hitbox"],width:0.3,height:0.3}

execute if data storage dynamic_crafting:config {values:{result_glow:1}} run summon text_display ~ ~1 ~ {billboard:"center",text_opacity:155,Rotation:[0F,90F],Tags:["dynamic_crafting.result.glow","dynamic_crafting.init"],brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]},text:{"atlas":"minecraft:particles","sprite":"flash","color":"#FCFCFC"},background:16579836,view_range:0.3}


	# GET AND MERGE DATA

execute in dynamic_crafting:crafters positioned ~ ~1 ~ run tag @e[type=item,limit=1,sort=arbitrary,distance=0..0.75,nbt={Age:1s}] add dynamic_crafting.result.item

execute positioned ~ ~1 ~ as @n[tag=dynamic_crafting.result.visual,tag=dynamic_crafting.init,distance=0..0.25] in dynamic_crafting:crafters run data modify entity @s item set from entity @n[tag=dynamic_crafting.result.item] Item
execute if data storage dynamic_crafting:config {values:{item_count:1}} positioned ~ ~1 ~ unless data entity @n[tag=dynamic_crafting.result.visual,tag=dynamic_crafting.init,distance=0..0.25] {item:{count:1}} run summon text_display ~ ~ ~ {billboard:"center",shadow:1b,Rotation:[0F,90F],Tags:["dynamic_crafting.result.count","dynamic_crafting.init"],brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]},text:["","×"],background:0,view_range:0.06}
execute if data storage dynamic_crafting:config {values:{item_count:1}} positioned ~ ~1 ~ as @n[tag=dynamic_crafting.result.count,tag=dynamic_crafting.init,distance=0..0.25] at @s run data modify entity @s text.text set string entity @n[tag=dynamic_crafting.result.visual,tag=dynamic_crafting.init,distance=0..0.25] item.count


execute positioned ~ ~1 ~ in dynamic_crafting:crafters run kill @n[tag=dynamic_crafting.result.item]

execute positioned ~ ~1 ~ run scoreboard players set @n[tag=dynamic_crafting.result.visual,tag=dynamic_crafting.init,distance=0..0.25] dynamic_crafting.values 30


	# GET RARITY AND MODIFY GLOW

summon armor_stand ~ ~1 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,HasVisualFire:0b,Small:1b,Marker:1b,Invisible:1b,NoBasePlate:1b,Tags:["dynamic_crafting.result.temp"]}
execute positioned ~ ~1 ~ run data modify entity @n[tag=dynamic_crafting.result.temp] equipment.mainhand set from entity @n[tag=dynamic_crafting.result.visual,distance=0..0.25] item

execute positioned ~ ~1 ~ as @n[tag=dynamic_crafting.result.temp] if predicate dynamic_crafting:selected_rarity/uncommon run data modify entity @n[tag=dynamic_crafting.result.glow,distance=0..0.25] text."color" set value "#FCFC54"
execute positioned ~ ~1 ~ as @n[tag=dynamic_crafting.result.temp] if predicate dynamic_crafting:selected_rarity/rare run data modify entity @n[tag=dynamic_crafting.result.glow,distance=0..0.25] text."color" set value "#54FCFC"
execute positioned ~ ~1 ~ as @n[tag=dynamic_crafting.result.temp] if predicate dynamic_crafting:selected_rarity/epic run data modify entity @n[tag=dynamic_crafting.result.glow,distance=0..0.25] text."color" set value "#FC54FC"

execute positioned ~ ~1 ~ run kill @n[tag=dynamic_crafting.result.temp]


	# SOUND

execute if data storage dynamic_crafting:config {values:{item_sounds:1}} run playsound minecraft:block.trial_spawner.spawn_item_begin block @a ~ ~ ~ 1 2


	# GET POSSIBLE REMAINDERS

execute positioned ~ ~1 ~ in dynamic_crafting:crafters as @e[type=item,sort=arbitrary,distance=0..0.75,nbt={Age:1s}] at @s align xyz positioned ~0.5 ~0.6 ~0.5 run function dynamic_crafting:craft/remainder/save