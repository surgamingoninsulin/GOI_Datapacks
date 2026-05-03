#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.remainder dummy

# Prepare Data
$execute store result score *value private.data_api.remainder run data get $(type) $(target) $(nbt)
$scoreboard players set *multiply private.data_api.remainder $(value)

# Output Data
$execute store result $(type) $(target) $(nbt) int 1 run scoreboard players operation *value private.data_api.remainder %= *multiply private.data_api.remainder

# Close
scoreboard objectives remove private.data_api.remainder