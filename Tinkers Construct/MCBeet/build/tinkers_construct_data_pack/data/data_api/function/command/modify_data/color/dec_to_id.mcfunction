#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private dec_to_id.value set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private dec_to_id.return set from storage data_api:private dec_to_id.value
function data_api:command/modify_data/return/return_dec {nbt: "dec_to_id.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private dec_to_id{return: ["dec"]} \
    run function data_api:command/modify_data/number/remainder {\
        nbt: "dec_to_id.value", \
        target: "data_api:private", \
        type: "storage", \
        value: 16777216}

# Function
$execute if data storage data_api:private dec_to_id{return: ["dec"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/color/dec_to_rgb {nbt: "dec_to_id.value", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/color/rgb_to_id {pool: "$(pool)", nbt: "dec_to_id.value", target: "data_api:private", type: "storage"}']}

# Output Data
$execute if data storage data_api:private dec_to_id{return: ["dec"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private dec_to_id.value

# Close
data remove storage data_api:private dec_to_id