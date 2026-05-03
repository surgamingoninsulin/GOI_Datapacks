#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.absolute_value dummy

# Prepare Data
scoreboard players set *multiply private.data_api.absolute_value -1
$execute store result score *value private.data_api.absolute_value run data get $(type) $(target) $(nbt)

# Output Data
$execute store result $(type) $(target) $(nbt) int 1 \
    if score *value private.data_api.absolute_value matches ..-1 \
    run scoreboard players operation *value private.data_api.absolute_value *= *multiply private.data_api.absolute_value

# Close
scoreboard objectives remove private.data_api.absolute_value