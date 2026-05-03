#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private function_from_array.list set value $(functions)

# Prepare Data
data modify storage data_api:private function_from_array.input set from storage data_api:private function_from_array.list[0]
data modify storage data_api:private function_from_array.input set from storage data_api:private function_from_array.list[0].function
execute if data storage data_api:private function_from_array.list[0] run function data_api:command/run_function/from_array_loop with storage data_api:private function_from_array

# Function
function data_api:command/run_command/from_array with storage data_api:private function_from_array.output

# Close
data remove storage data_api:private function_from_array