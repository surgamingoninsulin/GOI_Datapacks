execute positioned ~0.5 ~0.1 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["sf.machine","sf.new","sf.machine.advanced_crafter"],NoGravity:1b,Invulnerable:1b,Silent:1b}
execute positioned ~0.5 ~0.1 ~0.5 as @e[type=minecraft:marker,tag=sf.new,distance=..0.1,sort=nearest,limit=1] run scoreboard players operation @s sf.state = #sf.match sf.state
execute positioned ~0.5 ~0.1 ~0.5 as @e[type=minecraft:marker,tag=sf.new,distance=..0.1,sort=nearest,limit=1] run scoreboard players set @s sf.timer 80
execute positioned ~0.5 ~0.1 ~0.5 as @e[type=minecraft:marker,tag=sf.new,distance=..0.1,sort=nearest,limit=1] run scoreboard players set @s sf.lock 1
tag @e[type=minecraft:marker,tag=sf.new] remove sf.new

execute if score #sf.match sf.state matches 101 run function slimefun:machine/advanced_crafter/consume/101
execute if score #sf.match sf.state matches 102 run function slimefun:machine/advanced_crafter/consume/102
execute if score #sf.match sf.state matches 103 run function slimefun:machine/advanced_crafter/consume/103
execute if score #sf.match sf.state matches 104 run function slimefun:machine/advanced_crafter/consume/104
execute if score #sf.match sf.state matches 105 run function slimefun:machine/advanced_crafter/consume/105
execute if score #sf.match sf.state matches 106 run function slimefun:machine/advanced_crafter/consume/106

playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.6 1.3
tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Crafter started.","color":"green"}]
