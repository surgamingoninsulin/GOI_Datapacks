#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:protected return_array.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_array.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_array.override set value true

# Prepare Data
execute if data storage data_api:protected return_array{input: []} run data modify storage data_api:protected return_array.output set value true
execute if data storage data_api:protected return_array.input[0] run data modify storage data_api:protected return_array.output set value true

# Output Data
$execute if data storage data_api:protected return_array.output \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_array{override: true}", \
        if: [\
            'data modify storage data_api:private return_data.output append value "array"', \
            'data modify storage data_api:private return_data.output append value "list"'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["array", "list"]']}

# Close
data remove storage data_api:protected return_array