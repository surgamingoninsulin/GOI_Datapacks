#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.hex_to_rgb dummy
$data modify storage data_api:private hex_to_rgb.input set from $(type) $(target) $(nbt)

# Return Type
$data modify storage data_api:private hex_to_rgb.return set from $(type) $(target) $(nbt)
function data_api:command/modify_data/return/return_hex {nbt: "hex_to_rgb.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private hex_to_rgb{return: ["hex"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players set *multiply private.data_api.hex_to_rgb 16', \
            'function data_api:command/modify_data/string/to_case {case: "upper", nbt: "hex_to_rgb.input", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/string/to_array {nbt: "hex_to_rgb.input", target: "data_api:private", type: "storage"}', \
            'data remove storage data_api:private hex_to_rgb.input[0]', \
            'function data_api:command/modify_data/array/reverse_order {nbt: "hex_to_rgb.input", target: "data_api:private", type: "storage"}']}

# Function
execute if data storage data_api:private hex_to_rgb{return: ["hex"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/color/hex_to_rgb_macro {path: "b"}', \
            'function data_api:command/modify_data/color/hex_to_rgb_macro {path: "g"}', \
            'function data_api:command/modify_data/color/hex_to_rgb_macro {path: "r"}']}

# Output Data
$execute if data storage data_api:private hex_to_rgb{return: ["hex"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private hex_to_rgb.output

# Close
scoreboard objectives remove private.data_api.hex_to_rgb
data remove storage data_api:private hex_to_rgb