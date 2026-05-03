advancement revoke @s only slimefun:use_activator
execute if data entity @s SelectedItem.components."minecraft:custom_data".slimefun.activator run function slimefun:machine/activate_under_player
execute unless data entity @s SelectedItem.components."minecraft:custom_data".slimefun.activator run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Use the real Slimefun Activator stick.","color":"red"}]
