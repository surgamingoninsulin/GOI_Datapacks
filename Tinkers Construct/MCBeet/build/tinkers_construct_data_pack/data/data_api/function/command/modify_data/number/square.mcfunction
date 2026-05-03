#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.square dummy

# Prepare Data
$execute store result score *value private.data_api.square run data get $(type) $(target) $(nbt)

# Output Data
$execute store result $(type) $(target) $(nbt) int 1 run scoreboard players operation *value private.data_api.square *= *value private.data_api.square

# Close
scoreboard objectives remove private.data_api.square