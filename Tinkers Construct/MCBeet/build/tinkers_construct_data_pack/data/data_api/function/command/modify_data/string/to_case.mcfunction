#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private to_case.mode set value '$(case)'
$data modify storage data_api:private to_case.input set from $(type) $(target) $(nbt)

# Set Mode
execute if data storage data_api:private to_case{mode: "upper"} run data modify storage data_api:private to_case.mode set value 0
execute if data storage data_api:private to_case{mode: "uppercase"} run data modify storage data_api:private to_case.mode set value 0
execute if data storage data_api:private to_case{mode: "lower"} run data modify storage data_api:private to_case.mode set value 1
execute if data storage data_api:private to_case{mode: "lowercase"} run data modify storage data_api:private to_case.mode set value 1

# Return Type
$data modify storage data_api:private to_case.return set from $(type) $(target) $(nbt)
data modify storage data_api:protected return_string.override set value false
function data_api:command/modify_data/return/return_string {nbt: "to_case.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private to_case{return: ["string"]} \
     run data modify storage data_api:private to_case.keys set value [\
          {values: ["A", "a"]}, {values: ["B", "b"]}, {values: ["C", "c"]}, {values: ["D", "d"]}, \
          {values: ["E", "e"]}, {values: ["F", "f"]}, {values: ["G", "g"]}, {values: ["H", "h"]}, \
          {values: ["I", "i"]}, {values: ["J", "j"]}, {values: ["K", "k"]}, {values: ["L", "l"]}, \
          {values: ["M", "m"]}, {values: ["N", "n"]}, {values: ["O", "o"]}, {values: ["P", "p"]}, \
          {values: ["Q", "q"]}, {values: ["R", "r"]}, {values: ["S", "s"]}, {values: ["T", "t"]}, \
          {values: ["U", "u"]}, {values: ["V", "v"]}, {values: ["W", "w"]}, {values: ["X", "x"]}, \
          {values: ["Y", "y"]}, {values: ["Z", "z"]}]
execute if data storage data_api:private to_case{return: ["string"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
                'function data_api:command/modify_data/string/to_array {nbt: "to_case.input", target: "data_api:private", type: "storage"}', \
                'data modify storage data_api:private to_case.input set from storage data_api:private to_case.input', \
                'data modify storage data_api:private to_case.check set from storage data_api:private to_case.input[0]']}

# Function
execute if data storage data_api:private to_case{return: ["string"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/string/to_case_loop with storage data_api:private to_case', \
            'function data_api:command/modify_data/array/to_string {nbt: "to_case.output", target: "data_api:private", type: "storage"}']}

# Output Data
$execute if data storage data_api:private to_case{return: ["string"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private to_case.output

# Close
data remove storage data_api:private to_case