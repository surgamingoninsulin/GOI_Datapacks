#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:protected return_number merge value {pass: false}
$data modify storage data_api:protected return_number.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_number.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_number.override set value true

# Prepare Data
execute unless data storage data_api:protected return_number{input: []} \
    unless data storage data_api:protected return_number.input[] \
    unless data storage data_api:protected return_number.input{} \
    run data modify storage data_api:protected return_number.pass set value true

# Function
execute if data storage data_api:protected return_number{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number merge value {suffix: "b", value: "byte"}', \
            'function data_api:command/modify_data/return/return_number_macro with storage data_api:protected return_number']}
execute if data storage data_api:protected return_number{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number merge value {suffix: "d", value: "double"}', \
            'function data_api:command/modify_data/return/return_number_macro with storage data_api:protected return_number']}
execute if data storage data_api:protected return_number{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number merge value {suffix: "f", value: "float"}', \
            'function data_api:command/modify_data/return/return_number_macro with storage data_api:protected return_number']}
execute if data storage data_api:protected return_number{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number merge value {suffix: "i", value: "int"}', \
            'function data_api:command/modify_data/return/return_number_macro with storage data_api:protected return_number']}
execute if data storage data_api:protected return_number{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number merge value {suffix: "l", value: "long"}', \
            'function data_api:command/modify_data/return/return_number_macro with storage data_api:protected return_number']}
execute if data storage data_api:protected return_number{pass: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:protected return_number merge value {suffix: "s", value: "short"}', \
            'function data_api:command/modify_data/return/return_number_macro with storage data_api:protected return_number']}

# Modify Data
execute if data storage data_api:protected return_number.output run data modify storage data_api:protected return_number.output prepend value "number"

# Output Data
$execute if data storage data_api:protected return_number.output \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_number{override: true}", \
        if: [\
            'execute unless data storage data_api:private return_data{output: ["number"]} run data modify storage data_api:private return_data.output append value "number"', \
            'data modify storage data_api:private return_data.output append from storage data_api:protected return_number.output[1]'], \
        unless: ['data modify $(type) $(target) $(nbt) set from storage data_api:protected return_number.output']}

# Close
data remove storage data_api:protected return_number