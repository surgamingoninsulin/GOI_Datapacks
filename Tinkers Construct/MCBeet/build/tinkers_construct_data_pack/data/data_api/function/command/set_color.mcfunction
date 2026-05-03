#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private set_color set value {\
    value: {color: '$(value)', return: "dec"}, \
    command: [\
        'item modify $(type) $(target) $(slot) {function:"minecraft:set_components",components:{"minecraft:dyed_color":', \
        '}}']}
$function data_api:command/macro/_ {command: 'data modify storage data_api:private set_color.value.color set value $(value)'}

# Import Data
function data_api:command/modify_data/import {\
    from: {\
        nbt: "set_color.value", \
        storage: "data_api:private"}, \
    to: {\
        nbt: "set_color.value", \
        storage: "data_api:private"}}

# Return Type
data modify storage data_api:private set_color.return set from storage data_api:private set_color.value
function data_api:command/modify_data/return {nbt: "set_color.return", target: "data_api:private", type: "storage"}

# Function
execute if data storage data_api:private set_color{return: ["color"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private set_color.command insert 1 from storage data_api:private set_color.value', \
            'function data_api:command/modify_data/array/to_string {nbt: "set_color.command", target: "data_api:private", type: "storage"}', \
            'function data_api:command/macro/_ with storage data_api:private set_color']}

# Close
data remove storage data_api:private set_color