#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private merge_array set value {\
    action: '$(action)', \
    input: $(value), \
    mode: "data"}
$data modify storage data_api:private merge_array.output set from $(type) $(target) $(nbt)

# Return Type
execute if data storage data_api:private merge_array{output: []} run data modify storage data_api:private merge_array.return set value ["can_merge"]
execute if data storage data_api:private merge_array.output[0] run data modify storage data_api:private merge_array.return set value ["can_merge"]
execute unless data storage data_api:private merge_array.output run data modify storage data_api:private merge_array.return set value ["can_merge"]

# Prepare Data
execute if data storage data_api:private merge_array{return: ["can_merge"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private merge_array{input: []} run data modify storage data_api:private merge_array.mode set value "array"', \
            'execute if data storage data_api:private merge_array.input[0] run data modify storage data_api:private merge_array.mode set value "array"']}

# Function
execute if data storage data_api:private merge_array{return: ["can_merge"]} \
    if data storage data_api:private merge_array.input[0] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute unless data storage data_api:private merge_array{action: "append"} run function data_api:command/modify_data/array/reverse_order {nbt: "merge_array.input", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/array/merge_loop with storage data_api:private merge_array']}

# Output Data
$execute if data storage data_api:private merge_array{return: ["can_merge"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private merge_array.output

# Close
data remove storage data_api:private merge_array