#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private file_path set value {\
    output: "success", \
    pass: true}
$data modify storage data_api:private file_path.input set from $(type) $(target) $(nbt)
scoreboard objectives add private.data_api.file_path dummy

# Get Colon Count
data modify storage data_api:private file_path.colon_count set from storage data_api:private file_path.input
function data_api:command/modify_data/string/count {chars: [":"], nbt: "file_path.colon_count", target: "data_api:private", type: "storage"}
execute store result score *count private.data_api.file_path run data get storage data_api:private file_path.colon_count
execute if score *count private.data_api.file_path matches 2.. run data modify storage data_api:private file_path.output set value "invalid_id"

# Return Type
execute if data storage data_api:private file_path{output: "success"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private file_path.return set from storage data_api:private file_path.input', \
            'function data_api:command/modify_data/return/return_string {nbt: "file_path.return", target: "data_api:private", type: "storage"}', \
            'execute unless data storage data_api:private file_path{return: ["string"]} run data modify storage data_api:private file_path.output set value "invalid_data_type"']}

# Get Chars
data modify storage data_api:private file_path.char_list set value [\
    "a", "b", "c", "d", "e", "f", \
    "g", "h", "i", "j", "k", "l", \
    "m", "n", "o", "p", "q", "r", \
    "s", "t", "u", "v", "w", "x", \
    "y", "z", ":", "/", "-", "_"]
execute if data storage data_api:private file_path{output: "success"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private file_path.chars set from storage data_api:private file_path.input', \
            'function data_api:command/modify_data/string/to_array {nbt: "file_path.chars", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private file_path.check set from storage data_api:private file_path.chars[0]', \
            'function data_api:command/verify_file_path_loop with storage data_api:private file_path']}

# Get Syntax
execute if data storage data_api:private file_path{output: "success"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private file_path.chars set from storage data_api:private file_path.input', \
            'function data_api:command/modify_data/string/to_array {nbt: "file_path.chars", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private file_path.syntax.0 set from storage data_api:private file_path.chars[0]', \
            'function data_api:command/modify_data/array/reverse_order {nbt: "file_path.chars", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private file_path.syntax.1 set from storage data_api:private file_path.chars[0]']}
execute if data storage data_api:private file_path{output: "success"} \
    run function data_api:command/run_command/if_any {\
        commands: ['data modify storage data_api:private file_path.output set value "invalid_syntax"'], \
        conditions: [\
            'if data storage data_api:private file_path.syntax{0: ":"}', \
            'if data storage data_api:private file_path.syntax{1: ":"}', \
            'if data remove storage data_api:private file_path.syntax']}

# Split Input
execute if data storage data_api:private file_path{output: "success"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/string/split {chars: [":"], nbt: "file_path.input", target: "data_api:private", type: "storage"}', \
            'execute unless data storage data_api:private file_path.input[1] run data modify storage data_api:private file_path.output set value "single_value"']}

# Get Namespace
execute if data storage data_api:private file_path{output: "success"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private file_path.namespace set from storage data_api:private file_path.input[0]', \
            'function data_api:command/modify_data/string/count {chars: ["/"], nbt: "file_path.namespace", target: "data_api:private", type: "storage"}', \
            'execute unless data storage data_api:private file_path{namespace: 0} run data modify storage data_api:private file_path.output set value "invalid_namespace"']}

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private file_path.output

# Close
scoreboard objectives remove private.data_api.file_path
data remove storage data_api:private file_path