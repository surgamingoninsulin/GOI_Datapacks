execute at @s run particle minecraft:smoke ~ ~0.5 ~ 0.2 0.2 0.2 0 15 force
execute at @s run playsound minecraft:block.fire.extinguish player @a[distance=..12] ~ ~ ~ 0.7 0.8
execute at @s run tellraw @a[distance=..12] [{"text":"[Slimefun] ","color":"gold"},{"text":"Craft aborted: controller block was removed.","color":"red"}]
kill @s
