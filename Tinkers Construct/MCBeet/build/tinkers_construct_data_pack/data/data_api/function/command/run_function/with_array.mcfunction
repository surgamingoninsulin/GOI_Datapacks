#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private function_with_array set value {\
    function: "$(function)", \
    list: $(inputs)}

# Prepare Data
data modify storage data_api:private function_with_array.input set from storage data_api:private function_with_array.list[0]
execute if data storage data_api:private function_with_array.list[0] run function data_api:command/run_function/with_array_loop with storage data_api:private function_with_array

# Function
function data_api:command/run_command/from_array with storage data_api:private function_with_array.output

# Close
data remove storage data_api:private function_with_array