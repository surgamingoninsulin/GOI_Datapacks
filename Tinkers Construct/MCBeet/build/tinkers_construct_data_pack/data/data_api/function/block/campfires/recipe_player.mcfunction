#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
tag @s add private.data_api.check
$data modify storage data_api:private recipe.item set from entity @s data.Items[{Slot: $(slot)b}].components."minecraft:custom_data".smelting_output

# Prepare Data
execute if data storage data_api:private recipe.item{} \
    unless data storage data_api:private recipe.item.id \
    run function data_api:command/modify_data/import {\
        from: {\
            nbt: "recipe.item", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {\
            nbt: "recipe.item", \
            target: "data_api:private", \
            type: "storage"}}
function data_api:command/modify_data/convert {\
    nbt: "recipe.item", \
    return: "item", \
    target: "data_api:private", \
    type: "storage"}

# Modify Data
data remove storage data_api:private recipe.item.count
data modify storage data_api:private recipe.summon set value {\
    position: "~ ~ ~", \
    nbt: {Tags: ["private.data_api.smelt"]}, \
    type: "minecraft:item"}
data modify storage data_api:private recipe.summon.nbt.Item set from storage data_api:private recipe.item
execute at @p run function data_api:command/macro/summon with storage data_api:private recipe.summon

# Close
$execute if entity @n[type=minecraft:item, tag=private.data_api.smelt] run data remove block ~ ~ ~ Items[{Slot: $(slot)b}]
data remove storage data_api:private recipe