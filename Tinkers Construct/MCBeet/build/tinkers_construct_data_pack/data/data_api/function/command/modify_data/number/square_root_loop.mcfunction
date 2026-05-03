#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard players operation *check private.data_api.square_root = *output private.data_api.square_root
scoreboard players operation *check private.data_api.square_root += *increment private.data_api.square_root

# Prepare Data
scoreboard players operation *output private.data_api.square_root = *check private.data_api.square_root
scoreboard players operation *check private.data_api.square_root *= *check private.data_api.square_root

# Check Score
execute if score *check private.data_api.square_root > *value private.data_api.square_root run scoreboard players set *remove private.data_api.square_root 1
execute if score *value private.data_api.square_root matches 0.. if score *check private.data_api.square_root matches ..-1 run scoreboard players set *remove private.data_api.square_root 1
execute if score *value private.data_api.square_root matches ..-1 if score *check private.data_api.square_root matches 0.. run scoreboard players set *remove private.data_api.square_root 1
execute if score *check private.data_api.square_root = *value private.data_api.square_root run scoreboard players set *increment private.data_api.square_root 0

# Modify Score
execute if score *remove private.data_api.square_root matches 1 run scoreboard players operation *output private.data_api.square_root -= *increment private.data_api.square_root
execute if score *remove private.data_api.square_root matches 1 run scoreboard players operation *increment private.data_api.square_root /= *divide private.data_api.square_root
execute if score *remove private.data_api.square_root matches 1 run scoreboard players reset *remove private.data_api.square_root

# Close
execute if score *increment private.data_api.square_root matches 1.. run function data_api:command/modify_data/number/square_root_loop