#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private reverse_order.input set from $(type) $(target) $(nbt)

# Function
execute if data storage data_api:private reverse_order.input[1] run function data_api:command/modify_data/array/reverse_order_loop

# Output Data
$execute if data storage data_api:private reverse_order.output[1] run data modify $(type) $(target) $(nbt) set from storage data_api:private reverse_order.output

# Close
data remove storage data_api:private reverse_order