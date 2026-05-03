scoreboard players set #sf.handled sf.state 0

execute if score #sf.handled sf.state matches 0 at @s positioned ~ ~1 ~ run function slimefun:machine/try_fence_here
execute if score #sf.handled sf.state matches 0 at @s positioned ~1 ~1 ~ run function slimefun:machine/try_fence_here
execute if score #sf.handled sf.state matches 0 at @s positioned ~-1 ~1 ~ run function slimefun:machine/try_fence_here
execute if score #sf.handled sf.state matches 0 at @s positioned ~ ~1 ~1 run function slimefun:machine/try_fence_here
execute if score #sf.handled sf.state matches 0 at @s positioned ~ ~1 ~-1 run function slimefun:machine/try_fence_here

execute if score #sf.handled sf.state matches 0 run tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Click a machine fence with the Slimefun Activator.","color":"yellow"}]
