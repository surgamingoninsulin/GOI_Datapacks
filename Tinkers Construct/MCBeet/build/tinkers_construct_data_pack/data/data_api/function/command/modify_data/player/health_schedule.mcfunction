#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute as @a[tag=ping.data_api.modified_player_data] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'attribute @s minecraft:max_health modifier remove data_api:modified_player_data', \
            'tag @s remove ping.data_api.modified_player_data']}