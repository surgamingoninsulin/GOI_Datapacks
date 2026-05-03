#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:protected return_hex.pass set value true
$data modify storage data_api:protected return_hex.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_hex.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_hex.override set value true

# Return Type
data modify storage data_api:protected return_hex.return set from storage data_api:protected return_hex.input
data modify storage data_api:protected return_string.override set value false
function data_api:command/modify_data/return/return_string {nbt: "return_hex.return", target: "data_api:protected", type: "storage"}

# Prepare Data
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:protected return_hex{return: ["string"]}', \
    if: ['function data_api:command/modify_data/string/to_array {nbt: "return_hex.input", target: "data_api:protected", type: "storage"}'], \
    unless: ["data modify storage data_api:protected return_hex.pass set value false"]}

# Check Syntax
execute if data storage data_api:protected return_hex{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_hex.check set from storage data_api:protected return_hex.input[0]', \
            'data remove storage data_api:protected return_hex.input[0]', \
            'execute if data storage data_api:protected return_hex.input[6] run data modify storage data_api:protected return_hex.pass set value false', \
            'execute unless data storage data_api:protected return_hex{check: "#"} run data modify storage data_api:protected return_hex.pass set value false']}

# Function
execute if data storage data_api:protected return_hex{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_hex.output set from storage data_api:protected return_hex.input', \
            'function data_api:command/modify_data/array/to_string {nbt: "return_hex.output", target: "data_api:protected", type: "storage"}', \
            'function data_api:command/modify_data/string/to_case {case: "upper", nbt: "return_hex.output", target: "data_api:protected", type: "storage"}']}
execute if data storage data_api:protected return_hex{pass: true} \
    run function data_api:command/modify_data/string/validate_chars {\
        chars: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E ,F], \
        nbt: "return_hex.output", \
        target: "data_api:protected", \
        type: "storage"}

# Output Data
$execute if data storage data_api:protected return_hex{output: true} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_hex{override: true}", \
        if: [\
            'execute unless data storage data_api:private return_data{output: ["color"]} run data modify storage data_api:private return_data.output append value "color"', \
            'execute unless data storage data_api:private return_data{output: ["hex"]} run data modify storage data_api:private return_data.output append value "hex"'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["color", "hex"]']}

# Close
data remove storage data_api:protected return_hex