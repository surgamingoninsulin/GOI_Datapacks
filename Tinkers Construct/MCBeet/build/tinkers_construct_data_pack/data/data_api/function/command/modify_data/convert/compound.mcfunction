#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
execute unless data storage data_api:private convert{check: ["array"]} \
    unless data storage data_api:private convert{check: ["string"]} \
    run data modify storage data_api:private convert.output.value set from storage data_api:private convert.input

# Array
execute if data storage data_api:private convert{check: ["array"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private convert{input: []}', \
        if: ['data modify storage data_api:private convert.output set value {}'], \
        unless: [\
            'execute if data storage data_api:private convert.input[1] run function data_api:command/modify_data/array/to_compound {nbt: "convert.input", target: "data_api:private", type: "storage"}', \
            'execute unless data storage data_api:private convert.input[1] if data storage data_api:private convert.input[{}] run data modify storage data_api:private convert.output set from storage data_api:private convert.input[0]', \
            'execute unless data storage data_api:private convert.input[1] run data modify storage data_api:private convert.output.value set from storage data_api:private convert.input[0]']}

# String
execute if data storage data_api:private convert{check: ["string"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private convert{input: ""}', \
        if: ['data modify storage data_api:private convert.output set value {}'], \
        unless: [\
            'data modify storage data_api:private convert.output set from storage data_api:private convert.input', \
            'function data_api:command/modify_data/string/unpack {nbt: "convert.output", target: "data_api:private", type: "storage"}', \
            'execute unless data storage data_api:private convert.output{} run data remove storage data_api:private convert.output', \
            'execute unless data storage data_api:private convert.output run data modify storage data_api:private convert.output.value set from storage data_api:private convert.input']}