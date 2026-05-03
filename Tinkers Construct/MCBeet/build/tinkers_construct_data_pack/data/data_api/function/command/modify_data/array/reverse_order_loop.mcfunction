#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
data modify storage data_api:private reverse_order.output prepend from storage data_api:private reverse_order.input[0]

# Close
data remove storage data_api:private reverse_order.input[0]
execute if data storage data_api:private reverse_order.input[0] run function data_api:command/modify_data/array/reverse_order_loop