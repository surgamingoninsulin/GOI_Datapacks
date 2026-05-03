#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private split_string set value {\
    chars: $(chars), \
    nbt: "count_chars.list", \
    pass: true, \
    target: "data_api:private", \
    type: "storage"}
$data modify storage data_api:private split_string.input set from $(type) $(target) $(nbt)

# Return Type
$data modify storage data_api:private split_string.return set from $(type) $(target) $(nbt)
function data_api:command/modify_data/return/return_string {\
    nbt: "split_string.return", \
    target: "data_api:private", \
    type: "storage"}
execute unless data storage data_api:private split_string{return: ["string"]} run data modify storage data_api:private split_string.pass set value false

# Return Chars
execute if data storage data_api:private split_string{pass: true} \
    if data storage data_api:private split_string.chars{} \
    run data modify storage data_api:private split_string.pass set value false


# Prepare Data
execute if data storage data_api:private split_string{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private split_string.chars[0] run data modify storage data_api:private split_string.list set from storage data_api:private split_string.chars', \
            'execute unless data storage data_api:private split_string.chars[0] run data modify storage data_api:private split_string.list append from storage data_api:private split_string.chars', \
            'function data_api:command/modify_data/string/normalize_string with storage data_api:private split_string', \
            'function data_api:command/modify_data/string/to_array {nbt: "split_string.input", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private split_string.check set from storage data_api:private split_string.input[0]']}

# Function
execute if data storage data_api:private split_string{pass: true} run function data_api:command/modify_data/string/split_loop with storage data_api:private split_string

# Output Data
$execute if data storage data_api:private split_string{pass: true} run data modify $(type) $(target) $(nbt) set from storage data_api:private split_string.output

# Close
data remove storage data_api:private split_string