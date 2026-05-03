#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




	# GET & STORE NEW COUNT (MINUS ONE)

execute store result score .item.count.temp dynamic_crafting.values run data get entity @s item.count
scoreboard players remove .item.count.temp dynamic_crafting.values 1
execute store result entity @s item.count int 1 run scoreboard players get .item.count.temp dynamic_crafting.values


	# IF COUNT IS NONE => ITEM + COUNT REMOVED

execute if score .item.count.temp dynamic_crafting.values matches ..0 run data remove entity @s item
execute if score .item.count.temp dynamic_crafting.values matches ..0 as @n[tag=dynamic_crafting.slot.visual] at @s unless data entity @s item positioned ~ ~0.11 ~ run kill @n[tag=dynamic_crafting.slot.count,distance=0..0.125]


	# ELSE UPDATE COUNT

execute if score .item.count.temp dynamic_crafting.values matches 1.. as @n[tag=dynamic_crafting.slot.visual] at @s run function dynamic_crafting:slot/display_count

scoreboard players reset .item.count.temp dynamic_crafting.values