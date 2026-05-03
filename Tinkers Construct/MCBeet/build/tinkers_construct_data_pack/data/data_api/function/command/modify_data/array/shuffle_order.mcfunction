#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private shuffle_order.value set from $(type) $(target) $(nbt)

# Prepare Data
data modify storage data_api:private shuffle_order.slot set value -1
execute store result storage data_api:private shuffle_order.count int 1 if data storage data_api:private shuffle_order.value[]

# Function
execute if data storage data_api:private shuffle_order.value[1] run function data_api:command/modify_data/array/shuffle_order_loop with storage data_api:private shuffle_order

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private shuffle_order.modify

# Close
data remove storage data_api:private shuffle_order