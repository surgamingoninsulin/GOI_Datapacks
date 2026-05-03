#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private to_string.input set from $(type) $(target) $(nbt)

# Check Type
execute if data storage data_api:private to_string{input: []} run data modify storage data_api:private to_string.return set value ["array"]
execute if data storage data_api:private to_string.input[0] run data modify storage data_api:private to_string.return set value ["array"]

# Modify Data
execute if data storage data_api:private to_string{return: ["array"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private to_string.output set from storage data_api:private to_string.input[0]', \
            'data remove storage data_api:private to_string.input[0]', \
            'data modify storage data_api:private to_string.insert set from storage data_api:private to_string.input[0]', \
            'data remove storage data_api:private to_string.input[0]']}

# Function
execute if data storage data_api:private to_string{return: ["array"]} \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private to_string.insert', \
        if: ['function data_api:command/modify_data/array/to_string_loop with storage data_api:private to_string'], \
        unless: ['function data_api:command/modify_data/array/to_string_macro with storage data_api:private to_string']}

# Output Data
$execute if data storage data_api:private to_string{return: ["array"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private to_string.output

# Close
data remove storage data_api:private to_string