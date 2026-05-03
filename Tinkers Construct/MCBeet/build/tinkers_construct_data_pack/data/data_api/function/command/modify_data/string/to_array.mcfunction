#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.to_array dummy
$data modify storage data_api:private to_array.input set from $(type) $(target) $(nbt)

# Check Type
$data modify storage data_api:private to_array.return set from $(type) $(target) $(nbt)
data modify storage data_api:protected return_string.override set value false
function data_api:command/modify_data/return/return_string {nbt: "to_array.return", target: "data_api:private", type: "storage"}

# Modify Data
execute if data storage data_api:private to_array{return: ["string"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private to_array.end set value 1', \
            'data modify storage data_api:private to_array.start set value 0', \
            'execute store result score *count private.data_api.to_array run data get storage data_api:private to_array.input', \
            'scoreboard players set *end private.data_api.to_array 1']}

# Function
execute if data storage data_api:private to_array{return: ["string"]} run function data_api:command/modify_data/string/to_array_loop with storage data_api:private to_array

# Output Data
$execute if data storage data_api:private to_array{return: ["string"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private to_array.output

# Close
scoreboard objectives remove private.data_api.to_array
data remove storage data_api:private to_array