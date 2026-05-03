#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:protected return_range merge value {\
    return: {\
        max: 0, \
        min: 1}}
$data modify storage data_api:protected return_range.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_range.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_range.override set value true

# Prepare Data
data remove storage data_api:protected return_range.store
data modify storage data_api:protected return_range.store.max set from storage data_api:protected return_range.input.max
data modify storage data_api:protected return_range.store.max set from storage data_api:protected return_range.input[1]
data modify storage data_api:protected return_range.store.min set from storage data_api:protected return_range.input.min
data modify storage data_api:protected return_range.store.min set from storage data_api:protected return_range.input[0]

# Return Type
execute if data storage data_api:protected return_range.store \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_range.return merge from storage data_api:protected return_range.store', \
            'data modify storage data_api:protected return_number.override set value false', \
            'function data_api:command/modify_data/return/return_number {nbt: "return_range.return.min", target: "data_api:protected", type: "storage"}', \
            'data modify storage data_api:protected return_number.override set value false', \
            'function data_api:command/modify_data/return/return_number {nbt: "return_range.return.max", target: "data_api:protected", type: "storage"}']}

# Output Data
$execute if data storage data_api:protected return_range.return{max: ["number"], min: ["number"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_range{override: true}", \
        if: ['data modify storage data_api:private return_data.pass set value true'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["range"]']}

# Close
data remove storage data_api:protected return_range