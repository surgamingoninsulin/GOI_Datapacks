#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private convert.output set from storage data_api:private convert.input

# Array
execute if data storage data_api:private convert{check: ["array"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private convert{input: []}', \
        if: ['data modify storage data_api:private convert.output set value ""'], \
        unless: [\
            'data modify storage data_api:private convert.output set from storage data_api:private convert.input', \
            'function data_api:command/modify_data/array/to_string {nbt: "convert.output", target: "data_api:private", type: "storage"}']}

# Boolean
execute if data storage data_api:private convert{check: ["boolean"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private convert{input: false} run data modify storage data_api:private convert.output set value "false"', \
            'execute if data storage data_api:private convert{input: true} run data modify storage data_api:private convert.output set value "true"']}

# Compound
execute if data storage data_api:private convert{check: ["compound"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private convert{count: 0} run data modify storage data_api:private convert.output set value ""', \
            'execute if data storage data_api:private convert{count: 1} if data storage data_api:private convert.input.value run data modify storage data_api:private convert.output set from storage data_api:private convert.input.value', \
            'execute unless data storage data_api:private convert.output run data modify storage data_api:private convert.output set from storage data_api:private convert.input', \
            'function data_api:command/modify_data/compound/to_string {nbt: "convert.output", target: "data_api:private", type: "storage"}']}

# Close
data modify storage data_api:private convert.output set string storage data_api:private convert.output