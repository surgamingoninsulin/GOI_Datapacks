#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:protected return_dec.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_dec.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_dec.override set value true

# Return Type
data modify storage data_api:protected return_dec.return set from storage data_api:protected return_dec.input
data modify storage data_api:protected return_number.override set value false
function data_api:command/modify_data/return/return_number {nbt: "return_dec.return", target: "data_api:protected", type: "storage"}

# Output Data
$execute if data storage data_api:protected return_dec{return: ["int"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_dec{override: true}", \
        if: [\
            'execute unless data storage data_api:private return_data{output: ["color"]} run data modify storage data_api:private return_data.output append value "color"', \
            'execute unless data storage data_api:private return_data{output: ["dec"]} run data modify storage data_api:private return_data.output append value "dec"'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["color", "dec"]']}

# Close
data remove storage data_api:protected return_dec