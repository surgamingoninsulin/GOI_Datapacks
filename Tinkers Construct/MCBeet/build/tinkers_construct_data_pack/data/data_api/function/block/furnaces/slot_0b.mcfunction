#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard objectives add private.data_api.bool dummy
execute if data block ~ ~ ~ Items[{Slot: 0b}].components."minecraft:custom_data".smelting_output \
    store result score *dummy private.data_api.bool \
    run data modify entity @s data.RecipeUsed.input set \
        from block ~ ~ ~ Items[{Slot: 0b}].components."minecraft:custom_data".smelting_output
execute unless data block ~ ~ ~ Items[{Slot: 0b}].components."minecraft:custom_data".smelting_output \
    store result score *dummy private.data_api.bool \
    run data modify entity @s data.RecipeUsed.input set value "vanilla"

# Modify Data
execute if score *dummy private.data_api.bool matches 1 run function data_api:block/furnaces/recipe_check
execute unless data block ~ ~ ~ {cooking_time_spent: 0s} run data modify block ~ ~-1 ~ TransferCooldown set value 2

# Close
data modify entity @s data.Items.slot0 set value true
scoreboard objectives remove private.data_api.bool