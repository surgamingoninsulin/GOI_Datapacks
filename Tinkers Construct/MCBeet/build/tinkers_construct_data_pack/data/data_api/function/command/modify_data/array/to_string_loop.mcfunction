#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private to_string.insert
data modify storage data_api:private to_string.insert set from storage data_api:private to_string.input[0]

# Modify Data
$data modify storage data_api:private to_string.output set value '$(output)$(insert)'

# Close
data remove storage data_api:private to_string.input[0]
execute if data storage data_api:private to_string.insert run function data_api:command/modify_data/array/to_string_loop with storage data_api:private to_string