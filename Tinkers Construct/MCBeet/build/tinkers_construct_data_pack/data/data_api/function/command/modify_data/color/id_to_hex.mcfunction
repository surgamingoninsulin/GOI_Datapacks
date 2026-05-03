#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private id_to_hex set value {\
    data: "hex", \
    path: "id_to_hex"}
$data modify storage data_api:private id_to_hex.input set from $(type) $(target) $(nbt)
function data_api:command/modify_data/string/to_case {case: "lower", nbt: "id_to_hex.input", target: "data_api:private", type: "storage"}

# Return Type
data modify storage data_api:private id_to_hex.return set from storage data_api:private id_to_hex.input
function data_api:command/modify_data/return/return_color_id {nbt: "id_to_hex.return", target: "data_api:private", type: "storage"}

# Function
execute if data storage data_api:private id_to_hex{return: ["color_id"]} run function data_api:command/modify_data/color/get_color_value with storage data_api:private id_to_hex

# Output Data
$execute if data storage data_api:private id_to_hex.output run data modify $(type) $(target) $(nbt) set from storage data_api:private id_to_hex.output

# Close
data remove storage data_api:private id_to_hex