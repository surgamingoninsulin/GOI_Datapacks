#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private crafting_output.item set from entity @s Item.components."minecraft:custom_data".crafting_output
$data modify storage data_api:private crafting_output.check set value $(number)

# Check Data
function data_api:command/modify_data/number/subtract {\
    nbt: "crafting_output.check", \
    target: "data_api:private", \
    type: "storage", \
    value: 1}
function data_api:item/tags/crafting_output/check with storage data_api:private crafting_output

# Prepare Data
function data_api:command/modify_data/import {\
    from: {\
        nbt: "crafting_output.item", \
        target: "data_api:private", \
        type: "storage"}, \
    to: {\
        nbt: "crafting_output.item", \
        target: "data_api:private", \
        type: "storage"}}
function data_api:command/modify_data/convert {\
    nbt: "crafting_output.item", \
    return: "item", \
    target: "data_api:private", \
    type: "storage"}
data modify storage data_api:private crafting_output.item.count set from entity @s Item.count

# Output Data
execute if data storage data_api:private crafting_output{export: true} \
    run function data_api:command/modify_data/export {\
        from: {\
            nbt: "crafting_output.item", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {inventory: "@p[tag=item.user]"}}
execute if data storage data_api:private crafting_output{export: true} run kill @s
execute unless data storage data_api:private crafting_output{export: true} run data modify entity @s Item set from storage data_api:private crafting_output.item

# Close
data remove storage data_api:private crafting_output