#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute unless data storage data_api:private convert{check: ["compound"]} unless data storage data_api:private convert{check: ["string"]} run data modify storage data_api:private convert.output append from storage data_api:private convert.input

# Compound (blank)
execute if data storage data_api:private convert{check: ["compound"]} if data storage data_api:private convert{count: 0} run data modify storage data_api:private convert.output set value []
# Compound (special)
execute if data storage data_api:private convert{check: ["compound"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private convert{count: 1} if data storage data_api:private convert.input.value run data modify storage data_api:private convert.output append from storage data_api:private convert.input.value', \
            'execute unless data storage data_api:private convert.output if data storage data_api:private convert.input.0 run data modify storage data_api:private convert.array.start set value 0', \
            'execute if data storage data_api:private convert.array run data modify storage data_api:private convert.array.store set from storage data_api:private convert.input', \
            'execute if data storage data_api:private convert.array store result score *end private.data_api.convert run data get storage data_api:private convert.input', \
            'execute if data storage data_api:private convert.array run function data_api:command/modify_data/convert/array_from_compound with storage data_api:private convert.array', \
            'data remove storage data_api:private convert.array']} 
# Compound (other)
execute if data storage data_api:private convert{check: ["compound"]} unless data storage data_api:private convert.output run data modify storage data_api:private convert.output append from storage data_api:private convert.input

# String
execute if data storage data_api:private convert{check: ["string"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private convert{input: ""}', \
        if: ['data modify storage data_api:private convert.output set value []'], \
        unless: [\
            'data modify storage data_api:private convert.output set from storage data_api:private convert.input', \
            'function data_api:command/modify_data/string/unpack {nbt: "convert.output", target: "data_api:private", type: "storage"}', \
            'execute unless data storage data_api:private convert{output: []} unless data storage data_api:private convert.output[] run data remove storage data_api:private convert.output', \
            'execute unless data storage data_api:private convert.output run function data_api:command/modify_data/string/to_array {nbt: "convert.input", target: "data_api:private", type: "storage"}']}