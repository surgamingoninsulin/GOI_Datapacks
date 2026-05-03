#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Base Types
data modify storage data_api:store data_types append value {id: "array", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_array {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}
data modify storage data_api:store data_types append value {id: "boolean", pack: "genmode:data_api", type: "data", value: ["0", "1", "false", "true"]}
data modify storage data_api:store data_types append value {id: "compound", pack: "genmode:data_api", type: "data", value: "{}"}
data modify storage data_api:store data_types append value {id: "string", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_string {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}
data modify storage data_api:store data_types append value {id: "number", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_number {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}

# Color Types
data modify storage data_api:store data_types append value {id: "color_id", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_color_id {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}
data modify storage data_api:store data_types append value {id: "dec", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_dec {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}
data modify storage data_api:store data_types append value {id: "hex", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_hex {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}
data modify storage data_api:store data_types append value {id: "rgb", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_rgb {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}

# Number Types
data modify storage data_api:store data_types append value {id: "binary", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_binary {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}
data modify storage data_api:store data_types append value {id: "range", pack: "genmode:data_api", type: "function", value: 'data_api:command/modify_data/return/return_range {nbt: "return_data.input", target: "data_api:private", type: "storage"}'}