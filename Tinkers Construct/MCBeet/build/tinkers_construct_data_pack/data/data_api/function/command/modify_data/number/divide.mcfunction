#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.divide dummy

# Prepare Data
$execute store result score *value private.data_api.divide run data get $(type) $(target) $(nbt)
$scoreboard players set *multiply private.data_api.divide $(value)

# Output Data
$execute store result $(type) $(target) $(nbt) int 1 run scoreboard players operation *value private.data_api.divide /= *multiply private.data_api.divide

# Close
scoreboard objectives remove private.data_api.divide