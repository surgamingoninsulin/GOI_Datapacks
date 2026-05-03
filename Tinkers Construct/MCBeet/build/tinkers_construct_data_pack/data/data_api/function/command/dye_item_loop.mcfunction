#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private dye_item.check set value {return: "rgb"}
data modify storage data_api:private dye_item.check.color set from storage data_api:private dye_item.inputs[0]

# Import Data
function data_api:command/modify_data/import {\
    from: {nbt: "dye_item.check", storage: "data_api:private"}, \
    to: {nbt: "dye_item.check", target: "data_api:private", type: "storage"}}

# Return Type
data modify storage data_api:private dye_item.return set from storage data_api:private dye_item.check
function data_api:command/modify_data/return {nbt: "dye_item.return", target: "data_api:private", type: "storage"}

# Add to Output
execute if data storage data_api:private dye_item{return: ["color"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private dye_item.output.b append from storage data_api:private dye_item.check.b', \
            'data modify storage data_api:private dye_item.output.g append from storage data_api:private dye_item.check.g', \
            'data modify storage data_api:private dye_item.output.r append from storage data_api:private dye_item.check.r']}

# Close
data remove storage data_api:private dye_item.inputs[0]
execute if data storage data_api:private dye_item.inputs[0] run function data_api:command/dye_item_loop