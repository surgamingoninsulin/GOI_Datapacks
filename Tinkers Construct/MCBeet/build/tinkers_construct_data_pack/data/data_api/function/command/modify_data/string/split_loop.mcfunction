#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private split_string.mode set value "insert"
$execute if data storage data_api:private split_string{list: ["$(check)"]} run data modify storage data_api:private split_string.mode set value "store"

# Modify Data (insert)
execute if data storage data_api:private split_string{mode: "insert"} run data modify storage data_api:private split_string.store append from storage data_api:private split_string.check
data remove storage data_api:private split_string.input[0]
execute unless data storage data_api:private split_string.input[0] run data modify storage data_api:private split_string.mode set value "store"
# Modify Data (store)
execute if data storage data_api:private split_string{mode: "store"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/array/to_string {nbt: "split_string.store", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private split_string.output append from storage data_api:private split_string.store', \
            'data remove storage data_api:private split_string.store']}

# Close
data modify storage data_api:private split_string.check set from storage data_api:private split_string.input[0]
execute if data storage data_api:private split_string.input[0] run function data_api:command/modify_data/string/split_loop with storage data_api:private split_string