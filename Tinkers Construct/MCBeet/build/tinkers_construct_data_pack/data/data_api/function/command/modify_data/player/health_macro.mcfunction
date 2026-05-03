#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$attribute @s minecraft:max_health modifier add data_api:modified_player_data $(value) add_value

# Function
schedule function data_api:command/modify_data/player/health_schedule 2t append

# Close
tag @s add ping.data_api.modified_player_data