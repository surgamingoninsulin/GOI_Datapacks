#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.restrict dummy
$data modify storage data_api:private restrict.range set value $(range)
$data modify storage data_api:private restrict.input set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private restrict.return set from storage data_api:private restrict.input
function data_api:command/modify_data/return/return_number {nbt: "restrict.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private restrict{return: ["number"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private restrict.return set from storage data_api:private restrict.range', \
            'function data_api:command/modify_data/return/return_range {nbt: "restrict.return", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private restrict{return: ["range"]} \
    run function data_api:command/modify_data/number/normalize_range {\
        nbt: "restrict.range", \
        target: "data_api:private", \
        type: "storage"}

# Function 
execute if data storage data_api:private restrict{return: ["range"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute store result score *value private.data_api.restrict run data get storage data_api:private restrict.input', \
            'function data_api:command/modify_data/number/restrict_macro with storage data_api:private restrict.range']}

# Output Data
$execute if data storage data_api:private restrict{return: ["range"]} \
    store result $(type) $(target) $(nbt) int 1 \
    run scoreboard players get *value private.data_api.restrict

# Close
scoreboard objectives remove private.data_api.restrict
data remove storage data_api:private restrict