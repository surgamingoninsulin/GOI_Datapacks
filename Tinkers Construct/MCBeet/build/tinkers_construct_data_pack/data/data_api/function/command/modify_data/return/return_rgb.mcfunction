#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:protected return_rgb.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_rgb.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_rgb.override set value true

# Return Type
data modify storage data_api:protected return_rgb.return set from storage data_api:protected return_rgb.input
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:protected return_rgb.input{}', \
    if: [\
        'data modify storage data_api:protected return_rgb.return set value ["compound"]', \
        'function data_api:command/modify_data/compound/to_case {case: "lower", nbt: "return_rgb.input", target: "data_api:protected", type: "storage"}', \
        'data modify storage data_api:protected return_rgb.pass set value 1'], \
    unless: [\
        'data modify storage data_api:protected return_array.override set value false', \
        'function data_api:command/modify_data/return/return_array {nbt: "return_rgb.return", target: "data_api:protected", type: "storage"}']}
execute if data storage data_api:protected return_rgb{return: ["array"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_rgb.output.r set from storage data_api:protected return_rgb.input[0]', \
            'data modify storage data_api:protected return_rgb.output.g set from storage data_api:protected return_rgb.input[1]', \
            'data modify storage data_api:protected return_rgb.output.b set from storage data_api:protected return_rgb.input[2]', \
            'data modify storage data_api:protected return_rgb.pass set value 4']}

# Prepare Data
execute if data storage data_api:protected return_rgb{pass: 1} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_rgb.output.b set from storage data_api:protected return_rgb.input.b', \
            'data modify storage data_api:protected return_rgb.output.b set from storage data_api:protected return_rgb.input.blue', \
            'execute if data storage data_api:protected return_rgb.output.b run data modify storage data_api:protected return_rgb.pass set value 2']}
execute if data storage data_api:protected return_rgb{pass: 2} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_rgb.output.g set from storage data_api:protected return_rgb.input.g', \
            'data modify storage data_api:protected return_rgb.output.g set from storage data_api:protected return_rgb.input.green', \
            'execute if data storage data_api:protected return_rgb.output.g run data modify storage data_api:protected return_rgb.pass set value 3']}
execute if data storage data_api:protected return_rgb{pass: 3} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_rgb.output.r set from storage data_api:protected return_rgb.input.r', \
            'data modify storage data_api:protected return_rgb.output.r set from storage data_api:protected return_rgb.input.red', \
            'execute if data storage data_api:protected return_rgb.output.r run data modify storage data_api:protected return_rgb.pass set value 4']}

# Function
execute if data storage data_api:protected return_rgb{pass: 4} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number.override set value false', \
            'function data_api:command/modify_data/return/return_number {nbt: "return_rgb.output.b", target: "data_api:protected", type: "storage"}']}
execute if data storage data_api:protected return_rgb.output{b: ["int"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number.override set value false', \
            'function data_api:command/modify_data/return/return_number {nbt: "return_rgb.output.g", target: "data_api:protected", type: "storage"}']}
execute if data storage data_api:protected return_rgb.output{g: ["int"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number.override set value false', \
            'function data_api:command/modify_data/return/return_number {nbt: "return_rgb.output.r", target: "data_api:protected", type: "storage"}']}

# Output Data
$execute if data storage data_api:protected return_rgb.output{b: ["int"], g: ["int"], r: ["int"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_rgb{override: true}", \
        if: [\
            'execute unless data storage data_api:private return_data{output: ["color"]} run data modify storage data_api:private return_data.output append value "color"', \
            'execute unless data storage data_api:private return_data{output: ["rgb"]} run data modify storage data_api:private return_data.output append value "rgb"'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["color", "rgb"]']}

# Close
data remove storage data_api:protected return_rgb