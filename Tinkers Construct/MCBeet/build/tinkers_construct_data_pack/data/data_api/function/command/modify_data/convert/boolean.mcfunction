#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute unless data storage data_api:private convert{check: ["string"]} \
    store result storage data_api:private convert.input int 1 \
    run data get storage data_api:private convert.input

# String
execute if data storage data_api:private convert{check: ["string"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/string/to_case {case: "lower", nbt: "convert.input", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private convert{input: "false"} run data modify storage data_api:private convert.input set value 0']}

# Set Value
function data_api:command/run_command/as_ternary {\
    condition: "data storage data_api:private convert{input: 0}", \
    if: ["data modify storage data_api:private convert.output set value false"], \
    unless: ["data modify storage data_api:private convert.output set value true"]}