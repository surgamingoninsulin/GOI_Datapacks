#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:protected return_color_id merge value {\
    output: ["color"], \
    pass: false}
$data modify storage data_api:protected return_color_id.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_color_id.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_color_id.override set value true
function data_api:command/modify_data/string/to_case {case: "lower", nbt: "return_color_id.input", target: "data_api:protected", type: "storage"}

# Return Type
data modify storage data_api:protected return_color_id.return set from storage data_api:protected return_color_id.input
data modify storage data_api:protected return_string.override set value false
function data_api:command/modify_data/return/return_string {nbt: "return_color_id.return", target: "data_api:protected", type: "storage"}

# Function
execute if data storage data_api:protected return_color_id{return: ["string"]} run function data_api:command/modify_data/return/return_color_id_macro with storage data_api:protected return_color_id

# Output Data
$execute if data storage data_api:protected return_color_id{pass: true} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_color_id{override: true}", \
        if: [\
            'execute unless data storage data_api:private return_data{output: ["color"]} run data modify storage data_api:private return_data.output append value "color"', \
            'execute unless data storage data_api:private return_data{output: ["color_id"]} run data modify storage data_api:private return_data.output append value "color_id"', \
            'run data modify storage data_api:private return_data.output append from storage data_api:protected return_color_id.output[2]'], \
        unless: ['data modify $(type) $(target) $(nbt) set from storage data_api:protected return_color_id.output']}

# Close
data remove storage data_api:protected return_color_id