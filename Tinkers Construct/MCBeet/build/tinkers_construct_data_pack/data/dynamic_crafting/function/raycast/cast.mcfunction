#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




scoreboard players set @s dynamic_crafting.values 0
execute store result score .raycast.max_range dynamic_crafting.values run attribute @s minecraft:block_interaction_range base get 100
scoreboard players add .raycast.max_range dynamic_crafting.values 25
execute if score .raycast.max_range dynamic_crafting.values matches 3200.. run scoreboard players set .raycast.max_range dynamic_crafting.values 3200

$execute anchored eyes positioned ^ ^ ^ run function dynamic_crafting:raycast/step {block:$(block)}

scoreboard players reset @s dynamic_crafting.values
scoreboard players reset .raycast.max_range dynamic_crafting.values

$advancement revoke @s only dynamic_crafting:place_$(block)