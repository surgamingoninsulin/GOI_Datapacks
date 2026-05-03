#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Output Data
$data modify storage data_api:private merge_array.output $(action) from storage data_api:private merge_array.input[0]

# Close
data remove storage data_api:private merge_array.input[0]
execute if data storage data_api:private merge_array.input[0] run function data_api:command/modify_data/array/merge_loop with storage data_api:private merge_array