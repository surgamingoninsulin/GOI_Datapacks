#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage global:private summon.user.nbt.Passengers[0].Tags append value "private.global.passengers"

# Modify Data
data modify storage global:private summon.passengers append from storage global:private summon.user.nbt.Passengers[0]

# Close
data remove storage global:private summon.user.nbt.Passengers[0]
execute if data storage global:private summon.user.nbt.Passengers[0] run function data_api:command/summon/passengers