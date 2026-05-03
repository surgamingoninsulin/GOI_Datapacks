#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$execute store result storage data_api:private shuffle_order.slot int 1 run random value 0..$(count)

# Modify Data
$execute unless data storage data_api:private shuffle_order{slot: -1} run data modify storage data_api:private shuffle_order.modify append from storage data_api:private shuffle_order.value[$(slot)]
$execute unless data storage data_api:private shuffle_order{slot: -1} run data remove storage data_api:private shuffle_order.value[$(slot)]
execute unless data storage data_api:private shuffle_order.value[1] run data modify storage data_api:private shuffle_order.modify append from storage data_api:private shuffle_order.value[0]

# Close
execute store result storage data_api:private shuffle_order.count int 1 if data storage data_api:private shuffle_order.value[]
execute if data storage data_api:private shuffle_order.value[1] run function data_api:command/modify_data/array/shuffle_order_loop with storage data_api:private shuffle_order