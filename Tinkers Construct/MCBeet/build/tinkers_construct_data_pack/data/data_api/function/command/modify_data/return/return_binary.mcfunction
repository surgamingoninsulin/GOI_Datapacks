#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:protected return_binary.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_binary.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_binary.override set value true

# Return Type (string)
data modify storage data_api:protected return_binary.return set from storage data_api:protected return_binary.input
data modify storage data_api:protected return_string.override set value false
function data_api:command/modify_data/return/return_string {\
    nbt: "return_binary.return", \
    target: "data_api:protected", \
    type: "storage"}
# Return Type (int)
execute unless data storage data_api:protected return_binary{return: ["string"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number.override set value false', \
            'function data_api:command/modify_data/return/return_number {nbt: "return_binary.return", target: "data_api:protected", type: "storage"}']}
execute if data storage data_api:protected return_binary{return: ["int"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_binary.input set string storage data_api:protected return_binary.input', \
            'data modify storage data_api:protected return_binary.return set value ["string"]']}

# Prepare Data
execute if data storage data_api:protected return_binary{return: ["string"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_binary.values set from storage data_api:protected return_binary.input', \
            'function data_api:command/modify_data/string/to_array {nbt: "return_binary.values", target: "data_api:protected", type: "storage"}']}

# Function
execute if data storage data_api:protected return_binary{return: ["string"]} \
    unless data storage data_api:protected return_binary.values[8] \
    run function data_api:command/modify_data/string/validate_chars {\
        chars: [0, 1], \
        nbt: "return_binary.input", \
        target: "data_api:protected", \
        type: "storage"}

# Output Data
$execute if data storage data_api:protected return_binary{input: true} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_binary{override: true}", \
        if: ['data modify storage data_api:private return_data.pass set value true'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["binary"]']}

# Close
data remove storage data_api:protected return_binary