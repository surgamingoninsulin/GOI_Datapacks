#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private convert.modifiers set from storage data_api:private convert.input.modifiers[0]

# Function
function data_api:command/modify_data/convert/item_modify with storage data_api:private convert

# Modify Data
data remove storage data_api:private convert.input.modifiers[0]

# Close
execute if data storage data_api:private convert.input.modifiers[0] run function data_api:command/modify_data/convert/item_modify_loop