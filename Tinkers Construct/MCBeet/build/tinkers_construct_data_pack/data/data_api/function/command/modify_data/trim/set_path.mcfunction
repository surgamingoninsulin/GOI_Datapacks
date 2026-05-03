#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private trim.query

# Set New Path
data modify storage data_api:private trim.query.remove set from storage data_api:private trim.remove
data modify storage data_api:private trim.remove set from storage data_api:private trim.nbt[0]
data modify storage data_api:private trim.query.nbt prepend from storage data_api:private trim.nbt[0]
data modify storage data_api:private trim.query.nbt append value "."

# Modify Data
execute if data storage data_api:private trim.path[0] run data modify storage data_api:private trim.path[{}].nbt prepend value "."
execute if data storage data_api:private trim.path[0] run data modify storage data_api:private trim.path[{}].nbt prepend from storage data_api:private trim.nbt[0]
data modify storage data_api:private trim.path append from storage data_api:private trim.query

# Close
data remove storage data_api:private trim.nbt[0]
execute if data storage data_api:private trim.nbt[0] run function data_api:command/modify_data/trim/set_path