#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add private.data_api.run
execute store result storage data_api:private MACRO.level int 1 run scoreboard players get @s set.light

# Function
execute as @s[tag=private.data_api.run] \
    if block ~ ~ ~ #data_api:replaceable_by_light_block align xyz \
    unless entity @e[type=minecraft:marker, tag=block.data_api.glow, dx=0,dy=0,dz=0] \
    run function data_api:objective/set_light/summon with storage data_api:private MACRO
execute as @s[tag=private.data_api.run] if block ~ ~ ~ minecraft:light run tag @s remove private.data_api.run
execute as @s[tag=private.data_api.run] \
    positioned ~ ~1 ~ \
    if block ~ ~ ~ #data_api:replaceable_by_light_block align xyz \
    unless entity @e[type=minecraft:marker, tag=block.data_api.glow, dx=0,dy=0,dz=0] \
    run function data_api:objective/set_light/summon with storage data_api:private MACRO

# Close
tag @s remove private.data_api.run
data remove storage data_api:private MACRO
tag @s remove ping.data_api.glow