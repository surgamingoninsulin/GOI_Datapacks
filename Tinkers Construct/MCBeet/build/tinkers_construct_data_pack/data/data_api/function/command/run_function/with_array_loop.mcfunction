#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private function_with_array.list[0]

# Modify Data
$data modify storage data_api:private function_with_array.output.commands append value 'function $(function) $(input)'

# Prepare Data
data modify storage data_api:private function_with_array.input set from storage data_api:private function_with_array.list[0]

# Close
execute if data storage data_api:private function_with_array.list[0] run function data_api:command/run_function/with_array_loop with storage data_api:private function_with_array