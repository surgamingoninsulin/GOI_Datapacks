#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute unless entity @n[scores={set.light=1..15}, tag=ping.data_api.glow] run tag @e[scores={set.light=1..15}, tag=!ping.data_api.glow] add ping.data_api.glow

# Function
execute as @n[scores={set.light=1..15}, tag=ping.data_api.glow] at @s run function data_api:objective/set_light/main