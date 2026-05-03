#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




$summon interaction ~ ~ ~ {Rotation:[$(rot)F,90F],width:0.1875f,height:0.001f,Tags:["dynamic_crafting.slot.hitbox","dynamic_crafting.slot.$(slot)"]}
$summon item_display ~ ~ ~ {item_display:"none",Rotation:[$(rot)F,90F],Tags:["dynamic_crafting.slot.visual","dynamic_crafting.slot.$(slot)"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.15f,0.15f,0.15f]},view_range:0.1}

scoreboard players set @n[tag=dynamic_crafting.slot.hitbox] dynamic_crafting.values 0
