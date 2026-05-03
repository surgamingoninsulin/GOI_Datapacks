#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private import.return set from storage data_api:private import.from.color
function data_api:command/modify_data/return/return_string {nbt: "import.return", target: "data_api:private", type: "storage"}
execute if data storage data_api:private import{return: ["string"]} run function data_api:command/modify_data/string/to_case {case: "lower", nbt: "import.from.color", target: "data_api:private", type: "storage"}
execute if data storage data_api:private import.from{color: "random"} store result storage data_api:private import.from.color int 1 run random value 0..16777216
function data_api:command/run_command/if_any {\
    commands: ['data modify storage data_api:private import.from.return set value "color_id"'], \
    conditions: [\
        'if data storage data_api:private import.from{return: "id"}', \
        'if data storage data_api:private import.from{return: "name"}']}

# Return Data
data modify storage data_api:private import.return set from storage data_api:private import.from.color
function data_api:command/modify_data/return {nbt: "import.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private import{return: ["color_id"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private import.from{return: "color_id"} run function data_api:command/modify_data/string/to_case {case: "lower", nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "dec"} run function data_api:command/modify_data/color/id_to_dec {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "hex"} run function data_api:command/modify_data/color/id_to_hex {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "rgb"} run function data_api:command/modify_data/color/id_to_rgb {nbt: "import.from.color", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private import{return: ["dec"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private import.from{return: "color_id"} run function data_api:command/modify_data/color/dec_to_id {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "dec"} run function data_api:command/modify_data/number/remainder {nbt: "import.from.color", target: "data_api:private", type: "storage", value: 16777216}', \
            'execute if data storage data_api:private import.from{return: "hex"} run function data_api:command/modify_data/color/dec_to_hex {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "rgb"} run function data_api:command/modify_data/color/dec_to_rgb {nbt: "import.from.color", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private import{return: ["hex"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private import.from{return: "color_id"} run function data_api:command/modify_data/color/hex_to_id {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "dec"} run function data_api:command/modify_data/color/hex_to_dec {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "hex"} run function data_api:command/modify_data/string/to_case {case: "upper", nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "rgb"} run function data_api:command/modify_data/color/hex_to_rgb {nbt: "import.from.color", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private import{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private import.from{return: "color_id"} run function data_api:command/modify_data/color/rgb_to_id {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "dec"} run function data_api:command/modify_data/color/rgb_to_dec {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "hex"} run function data_api:command/modify_data/color/rgb_to_hex {nbt: "import.from.color", target: "data_api:private", type: "storage"}', \
            'execute if data storage data_api:private import.from{return: "rgb"} run function data_api:command/modify_data/color/normalize_rgb {nbt: "import.from.color", target: "data_api:private", type: "storage"}']}

# Output Data
execute if data storage data_api:private import{return: ["color"]} run data modify storage data_api:private import.from set from storage data_api:private import.from.color