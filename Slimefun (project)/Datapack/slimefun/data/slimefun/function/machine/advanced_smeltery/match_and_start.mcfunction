function slimefun:machine/advanced_smeltery/match_recipes
execute if score #sf.match sf.state matches 201..206 run function slimefun:machine/advanced_smeltery/start
execute if score #sf.match sf.state matches 0 run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"No matching Advanced Smeltery recipe. Drop single-item ingredients near the controller.","color":"yellow"}]
