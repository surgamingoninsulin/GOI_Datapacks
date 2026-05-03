#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute as @s[nbt=!{Health: 0.0f}] run tag @n[type=#minecraft:display_entities, tag=ping.data_api.model] add ping.data_api.alive

# Modify Data
data modify entity @n[type=#minecraft:display_entities, tag=ping.data_api.model] Rotation[0] set from entity @s Rotation[0]
data modify entity @n[type=#minecraft:display_entities, tag=ping.data_api.model] Rotation[1] set value 1.0f

# Close
tag @n[type=#minecraft:display_entities, tag=ping.data_api.model] add ping.data_api.vehicle