#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.subtract dummy

# Prepare Data
$execute store result score *value private.data_api.subtract run data get $(type) $(target) $(nbt)

# Output Data
$execute store result $(type) $(target) $(nbt) int 1 run scoreboard players remove *value private.data_api.subtract $(value)

# Close
scoreboard objectives remove private.data_api.subtract