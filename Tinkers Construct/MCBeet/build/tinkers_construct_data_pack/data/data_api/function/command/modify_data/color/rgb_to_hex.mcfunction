#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.rgb_to_hex dummy
$data modify storage data_api:private rgb_to_hex.input set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private rgb_to_hex.return set from storage data_api:private rgb_to_hex.input
function data_api:command/modify_data/return/return_rgb {\
    nbt: "rgb_to_hex.return", \
    target: "data_api:private", \
    type: "storage"}

# Prepare Data
execute if data storage data_api:private rgb_to_hex{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players set *multiply private.data_api.rgb_to_hex 16', \
            'function data_api:command/modify_data/color/normalize_rgb {nbt: "rgb_to_hex.input", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private rgb_to_hex.output append value "#"']}

# Calculate Values
execute if data storage data_api:private rgb_to_hex{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/color/rgb_to_hex_macro {channel: "r"}', \
            'function data_api:command/modify_data/color/rgb_to_hex_macro {channel: "g"}', \
            'function data_api:command/modify_data/color/rgb_to_hex_macro {channel: "b"}', \
            'function data_api:command/modify_data/array/to_string {nbt: "rgb_to_hex.output", target: "data_api:private", type: "storage"}']}

# Output Data
$execute if data storage data_api:private rgb_to_hex{return: ["rgb"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private rgb_to_hex.output

# Close
scoreboard objectives remove private.data_api.rgb_to_hex
data remove storage data_api:private rgb_to_hex