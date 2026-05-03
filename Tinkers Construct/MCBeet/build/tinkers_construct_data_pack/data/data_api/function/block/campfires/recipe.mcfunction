#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute as @n[type=minecraft:item, tag=!private.data_api.smelt, nbt={Age: 0s}, distance=..2] run tag @s add private.data_api.target
$data modify storage data_api:private recipe set from entity @s data.Items[{Slot: $(slot)b}].components."minecraft:custom_data".smelting_output

# Prepare Data
execute if data storage data_api:private recipe{} \
    unless data storage data_api:private recipe.id \
    run function data_api:command/modify_data/import {\
        from: {\
            nbt: "recipe", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {\
            nbt: "recipe", \
            target: "data_api:private", \
            type: "storage"}}
function data_api:command/modify_data/convert {\
    nbt: "recipe", \
    return: "item", \
    target: "data_api:private", \
    type: "storage"}

# Output Data
data modify entity @n[type=minecraft:item, tag=private.data_api.target] Item merge from storage data_api:private recipe

# Close
data remove storage data_api:private recipe
tag @e remove private.data_api.target