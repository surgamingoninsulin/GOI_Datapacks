#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private count_chars set value {\
    chars: $(chars), \
    nbt: "count_chars.list", \
    pass: true, \
    target: "data_api:private", \
    type: "storage"}
$data modify storage data_api:private count_chars.input set from $(type) $(target) $(nbt)
scoreboard objectives add private.data_api.count dummy

# Return Type
data modify storage data_api:private count_chars.return set from storage data_api:private count_chars.input
function data_api:command/modify_data/return/return_string {\
    nbt: "count_chars.return", \
    target: "data_api:private", \
    type: "storage"}
execute unless data storage data_api:private count_chars{return: ["string"]} run data modify storage data_api:private count_chars.pass set value false

# Return Chars
execute if data storage data_api:private count_chars{pass: true} \
    if data storage data_api:private count_chars.chars{} \
    run data modify storage data_api:private count_chars.pass set value false

# Prepare Data
execute if data storage data_api:private count_chars{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private count_chars.chars[0] run data modify storage data_api:private count_chars.list set from storage data_api:private count_chars.chars', \
            'execute unless data storage data_api:private count_chars.chars[0] run data modify storage data_api:private count_chars.list append from storage data_api:private count_chars.chars', \
            'function data_api:command/modify_data/string/normalize_string with storage data_api:private count_chars', \
            'function data_api:command/modify_data/string/to_array {nbt: "count_chars.input", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private count_chars.check set from storage data_api:private count_chars.input[0]']}

# Function
execute if data storage data_api:private count_chars{pass: true} run function data_api:command/modify_data/string/count_loop with storage data_api:private count_chars

# Output Data
$execute if data storage data_api:private count_chars{pass: true} \
    store result $(type) $(target) $(nbt) int 1 \
    run scoreboard players get *count private.data_api.count

# Close
scoreboard objectives remove private.data_api.count
data remove storage data_api:private count_chars