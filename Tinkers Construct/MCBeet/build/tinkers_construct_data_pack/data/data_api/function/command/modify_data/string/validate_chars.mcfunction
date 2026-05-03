#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
$data modify storage data_api:private validate_chars set value {chars: $(chars)}
$data modify storage data_api:private validate_chars.input set from $(type) $(target) $(nbt)

# Return Type (chars)
data modify storage data_api:private validate_chars.return set from storage data_api:private validate_chars.input
data modify storage data_api:protected return_string.override set value false
function data_api:command/modify_data/return/return_string {nbt: "validate_chars.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private validate_chars{return: ["string"]} \
    unless data storage data_api:private validate_chars.chars{} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:private validate_chars.chars[0]", \
        if: ["data modify storage data_api:private validate_chars.list set from storage data_api:private validate_chars.chars"], \
        unless: ["data modify storage data_api:private validate_chars.list append from storage data_api:private validate_chars.chars"]}
    
# Function
execute if data storage data_api:private validate_chars.list \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private validate_chars.pass set value true', \
            'function data_api:command/modify_data/string/normalize_string {nbt: "validate_chars.list", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/string/to_array {nbt: "validate_chars.input", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private validate_chars.check set string storage data_api:private validate_chars.input[0]', \
            'function data_api:command/modify_data/string/validate_chars_loop with storage data_api:private validate_chars']}

# Output Data
$execute if data storage data_api:private validate_chars.pass run data modify $(type) $(target) $(nbt) set from storage data_api:private validate_chars.pass

# Close
data remove storage data_api:private validate_chars