#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private id_to_dec set value {\
    data: "dec", \
    path: "id_to_dec"}
$data modify storage data_api:private id_to_dec.input set from $(type) $(target) $(nbt)
function data_api:command/modify_data/string/to_case {case: "lower", nbt: "id_to_dec.input", target: "data_api:private", type: "storage"}

# Return Type
data modify storage data_api:private id_to_dec.return set from storage data_api:private id_to_dec.input
function data_api:command/modify_data/return/return_color_id {nbt: "id_to_dec.return", target: "data_api:private", type: "storage"}

# Function
execute if data storage data_api:private id_to_dec{return: ["color_id"]} run function data_api:command/modify_data/color/get_color_value with storage data_api:private id_to_dec

# Output Data
$execute if data storage data_api:private id_to_dec.output run data modify $(type) $(target) $(nbt) set from storage data_api:private id_to_dec.output

# Close
data remove storage data_api:private id_to_dec