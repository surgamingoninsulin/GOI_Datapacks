#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private item_commands.convert_item set from storage data_api:private item_commands.check.convert_item

# Prepare Data
execute if data storage data_api:private item_commands.convert_item{} \
    unless data storage data_api:private item_commands.convert_item.id \
    run function data_api:command/modify_data/import {\
        from: {\
            nbt: "item_commands.convert_item", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {\
            nbt: "item_commands.convert_item", \
            target: "data_api:private", \
            type: "storage"}}

# Function
function data_api:command/modify_data/convert {\
    nbt: "item_commands.convert_item", \
    return: "item", \
    target: "data_api:private", \
    type: "storage"}

# Modify Data
data modify storage data_api:private item_commands.convert_item.count set from entity @s Item.count

# Output data
execute if data storage data_api:private item_commands.convert_item.id run data modify entity @s Item set from storage data_api:private item_commands.convert_item