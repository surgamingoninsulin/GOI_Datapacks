#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# KILL PREVIOUS COUNT (IF EXISTING)

execute positioned ~ ~0.11 ~ run kill @n[tag=dynamic_crafting.slot.count,distance=0..0.125]


	# SUMMON COUNT TEXT DISPLAY

execute if data storage dynamic_crafting:config {values:{item_count:1}} run summon text_display ~ ~0.11 ~ {billboard:"center",shadow:1b,Rotation:[0F,90F],Tags:["dynamic_crafting.slot.count","dynamic_crafting.init"],brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]},text:["","×"],background:0,view_range:0.03}


	# GET & MERGE COUNT

execute positioned ~ ~0.11 ~ run data modify entity @n[tag=dynamic_crafting.slot.count,tag=dynamic_crafting.init,distance=0..0.125] text.text set string entity @s item.count


	# KILL IF ONLY ONE ITEM COUNT

execute positioned ~ ~0.11 ~ if entity @s[nbt={item:{count:1}}] run kill @n[tag=dynamic_crafting.slot.count,tag=dynamic_crafting.init,distance=0..0.125]