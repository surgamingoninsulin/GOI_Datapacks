#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute if data entity @s data.RecipeUsed.input run data modify storage data_api:private recipe set from entity @s data.RecipeUsed.input

# Prepare Data
execute if data entity @s data.RecipeUsed.input \
    if data storage data_api:private recipe{} \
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
execute if data entity @s data.RecipeUsed.input \
    run function data_api:command/modify_data/convert {\
        nbt: "recipe", \
        return: "item", \
        target: "data_api:private", \
        type: "storage"}

# Modify Data
execute if data entity @s data.RecipeUsed.input run data modify entity @s data.RecipeUsed.output set from storage data_api:private recipe
execute if data entity @s data.RecipeUsed.input run data remove entity @s data.RecipeUsed.output.count
execute if data entity @s data.RecipeUsed.input run data modify block ~ ~ ~ Items[{Slot: 2b}] merge from entity @s data.RecipeUsed.output

# Fallback Data
execute unless data entity @s data.RecipeUsed.input run data modify entity @s data.RecipeUsed.output set from block ~ ~ ~ Items[{Slot: 2b}]

# Close
data remove storage data_api:private recipe
tag @s remove private.data_api.run