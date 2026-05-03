#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private hex_to_id.value set from $(type) $(target) $(nbt)
function data_api:command/modify_data/string/to_case {case: "upper", nbt: "hex_to_id.value", target: "data_api:private", type: "storage"}

# Return Type
data modify storage data_api:private hex_to_id.return set from storage data_api:private hex_to_id.value
function data_api:command/modify_data/return/return_hex {nbt: "hex_to_id.return", target: "data_api:private", type: "storage"}

# Function
$execute if data storage data_api:private hex_to_id{return: ["hex"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/color/hex_to_rgb {nbt: "hex_to_id.value", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/color/rgb_to_id {pool: "$(pool)", nbt: "hex_to_id.value", target: "data_api:private", type: "storage"}']}

# Output Data
$execute if data storage data_api:private hex_to_id{return: ["hex"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private hex_to_id.value

# Close
data remove storage data_api:private hex_to_id