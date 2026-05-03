#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute align xyz positioned ~0.5 ~0.5 ~0.5 run scoreboard players set @e[tag=dynamic_crafting.slot.hitbox,distance=0..0.75] dynamic_crafting.values 5

execute align xyz positioned ~0.5 ~ ~0.5 run scoreboard players set @e[tag=dynamic_crafting.block.crafting_table.tick,distance=0..0.75] dynamic_crafting.values 9

execute align xyz positioned ~0.5 ~ ~0.5 as @n[tag=dynamic_crafting.block.crafting_table.tick,distance=0..0.5] at @s positioned ~ ~0.8 ~ as @e[tag=dynamic_crafting.result.hitbox,distance=0..0.25] at @s run function dynamic_crafting:craft/result/remove

execute as @n[tag=dynamic_crafting.slot.visual] at @s run function dynamic_crafting:slot/display_count
execute as @n[tag=dynamic_crafting.slot.visual] at @s unless data entity @s item positioned ~ ~0.2 ~ run kill @n[tag=dynamic_crafting.slot.count,distance=0..0.125]