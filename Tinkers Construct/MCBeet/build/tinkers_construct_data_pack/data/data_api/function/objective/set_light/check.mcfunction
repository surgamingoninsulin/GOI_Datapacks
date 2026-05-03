#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute unless entity @e[type=minecraft:marker, tag=block.data_api.glow,tag=data_api.glow.ping2] \
    as @e[type=minecraft:marker, tag=block.data_api.glow,tag=!data_api.glow.ping2] at @s align xyz \
    unless entity @e[scores={set.light=1..15},dx=0,dy=0,dz=0] \
    run tag @s add data_api.glow.ping2

# Function
execute as @n[type=minecraft:marker, tag=data_api.glow.ping2] at @s run function data_api:objective/set_light/remove