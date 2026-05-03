#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:protected return_string.input set from $(type) $(target) $(nbt)
execute unless data storage data_api:protected return_string.override \
    if data storage data_api:private return_data \
    run data modify storage data_api:protected return_string.override set value true

# Modify Data
execute store success storage data_api:protected return_string.bool int 1 run data modify storage data_api:protected return_string.input set string storage data_api:protected return_string.input

# Override (array)
execute if data storage data_api:protected return_string.input[0] run data modify storage data_api:protected return_string.bool set value 1
execute if data storage data_api:protected return_string{input: []} run data modify storage data_api:protected return_string.bool set value 1
# Override (compound)
execute if data storage data_api:protected return_string.input{} run data modify storage data_api:protected return_string.bool set value 1

# Output Data
$execute if data storage data_api:protected return_string{bool: 0} \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:protected return_string{override: true}", \
        if: ['data modify storage data_api:private return_data.pass set value true'], \
        unless: ['data modify $(type) $(target) $(nbt) set value ["string"]']}

# Close
data remove storage data_api:protected return_string