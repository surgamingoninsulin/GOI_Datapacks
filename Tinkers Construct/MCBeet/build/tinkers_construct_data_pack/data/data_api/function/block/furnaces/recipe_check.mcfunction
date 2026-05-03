#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute if data entity @s data.RecipeUsed.input run data modify storage data_api:private recipe set from entity @s data.RecipeUsed.input

# Prepare Data
execute unless data entity @s data.RecipeUsed{input: "vanilla"} \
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
execute unless data entity @s data.RecipeUsed{input: "vanilla"} \
    run function data_api:command/modify_data/convert {\
        nbt: "recipe", \
        return: "item", \
        target: "data_api:private", \
        type: "storage"}

# Modify Data
data remove storage data_api:private recipe.count
execute if data entity @s data.RecipeUsed.output \
    store result score *dummy2 private.data_api.bool \
    run data modify storage data_api:private recipe set from entity @s data.RecipeUsed.output
execute unless data entity @s data.RecipeUsed.output run scoreboard players set *dummy2 private.data_api.bool 0

# If Score
execute if score *dummy2 private.data_api.bool matches 1 run function data_api:command/return_item_from_hopper/without_sides {slot: 0}
execute if score *dummy2 private.data_api.bool matches 1 run data remove entity @s data.RecipeUsed.input

# Close
data remove storage data_api:private recipe