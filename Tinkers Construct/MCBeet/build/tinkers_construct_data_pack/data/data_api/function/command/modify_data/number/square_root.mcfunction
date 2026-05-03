#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.square_root dummy
$execute store result score *value private.data_api.square_root run data get $(type) $(target) $(nbt)

# Prepare Data
scoreboard players set *divide private.data_api.square_root 10
scoreboard players set *increment private.data_api.square_root 10000

# Function
function data_api:command/modify_data/number/square_root_loop

# Output Data
$execute store result $(type) $(target) $(nbt) int 1 run scoreboard players get *output private.data_api.square_root

# Close
scoreboard objectives remove private.data_api.square_root