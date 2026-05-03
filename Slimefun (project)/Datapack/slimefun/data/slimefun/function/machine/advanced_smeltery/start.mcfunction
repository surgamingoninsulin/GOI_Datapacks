execute positioned ~0.5 ~0.1 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["sf.machine","sf.new","sf.machine.advanced_smeltery"],NoGravity:1b,Invulnerable:1b,Silent:1b}
execute positioned ~0.5 ~0.1 ~0.5 as @e[type=minecraft:marker,tag=sf.new,distance=..0.1,sort=nearest,limit=1] run scoreboard players operation @s sf.state = #sf.match sf.state
execute positioned ~0.5 ~0.1 ~0.5 as @e[type=minecraft:marker,tag=sf.new,distance=..0.1,sort=nearest,limit=1] run scoreboard players set @s sf.timer 120
execute positioned ~0.5 ~0.1 ~0.5 as @e[type=minecraft:marker,tag=sf.new,distance=..0.1,sort=nearest,limit=1] run scoreboard players set @s sf.lock 1
tag @e[type=minecraft:marker,tag=sf.new] remove sf.new

execute if score #sf.match sf.state matches 201 run function slimefun:machine/advanced_smeltery/consume/201
execute if score #sf.match sf.state matches 202 run function slimefun:machine/advanced_smeltery/consume/202
execute if score #sf.match sf.state matches 203 run function slimefun:machine/advanced_smeltery/consume/203
execute if score #sf.match sf.state matches 204 run function slimefun:machine/advanced_smeltery/consume/204
execute if score #sf.match sf.state matches 205 run function slimefun:machine/advanced_smeltery/consume/205
execute if score #sf.match sf.state matches 206 run function slimefun:machine/advanced_smeltery/consume/206

playsound minecraft:block.furnace.fire_crackle player @s ~ ~ ~ 0.7 0.9
tellraw @s [{"text":"[Slimefun] ","color":"gold"},{"text":"Advanced Smeltery started.","color":"green"}]
