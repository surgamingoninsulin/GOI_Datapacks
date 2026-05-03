execute as @a[scores={slimefun_help=1..}] run function slimefun:player/help
scoreboard players set @a[scores={slimefun_help=1..}] slimefun_help 0

execute as @e[type=minecraft:marker,tag=sf.machine] run function slimefun:machine/tick_one
