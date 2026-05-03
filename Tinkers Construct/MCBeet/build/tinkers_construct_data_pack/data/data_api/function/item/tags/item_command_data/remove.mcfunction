#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private item_commands.remove set value {\
    subtract: {\
        nbt: "item_commands.remove.count", \
        target: "data_api:private", \
        type: "storage"}}
data modify storage data_api:private item_commands.remove.subtract.value set from storage data_api:private item_commands.command_data.remove

# Modify Data
function data_api:command/run_command/as_ternary {\
    condition: "data storage data_api:private item_commands.remove.subtract{value: true}", \
    if: ["kill @s"], \
    unless: ["data modify storage data_api:private item_commands.remove.count set from entity @s Item.count"]}


# Function
execute if data storage data_api:private item_commands.remove.count \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/number/subtract with storage data_api:private item_commands.remove.subtract', \
            'function data_api:command/modify_data/number/restrict {nbt: "item_commands.remove.count", range: {min: 0}, target: "data_api:private", type: "storage"}', \
            'data modify entity @s Item.count set from storage data_api:private item_commands.remove.count']}

# Close
execute if data storage data_api:private item_commands.remove{count: 0} run kill @s