function slimefun:machine/advanced_crafter/match_recipes
execute if score #sf.match sf.state matches 101..106 run function slimefun:machine/advanced_crafter/start
execute if score #sf.match sf.state matches 0 run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"No matching Advanced Crafter recipe. Drop single-item ingredients near the controller.","color":"yellow"}]
