#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard players add *end private.data_api.to_array 1
scoreboard players add *start private.data_api.to_array 1

# Modify Data
$data modify storage data_api:private to_array.output append string storage data_api:private to_array.input $(start) $(end)
execute store result storage data_api:private to_array.array.end int 1 run scoreboard players get *end private.data_api.to_array
execute store result storage data_api:private to_array.array.start int 1 run scoreboard players get *start private.data_api.to_array

# Close
execute unless score *end private.data_api.to_array > *count private.data_api.to_array run function data_api:command/modify_data/string/to_array_loop with storage data_api:private to_array.array