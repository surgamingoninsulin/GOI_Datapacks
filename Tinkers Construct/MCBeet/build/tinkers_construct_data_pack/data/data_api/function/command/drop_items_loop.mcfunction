#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
summon minecraft:item ~ -100 ~ {\
    Item: {id: "minecraft:stone"}, \
    Tags: ["private.data_api.item"]}

# Modify Data
execute if data storage data_api:private drop_items.drop[0].components."minecraft:custom_data"{delete: true} run data modify storage data_api:private drop_items.drop[0].id set value "minecraft:air"
execute if data storage data_api:private drop_items.drop[0].components."minecraft:custom_data"{temporary_data: true} run data remove storage data_api:private drop_items.drop[0].components."minecraft:custom_data"
data modify entity @n[type=minecraft:item, tag=private.data_api.item] Item set from storage data_api:private drop_items.drop[0]

# Summon
tp @n[type=minecraft:item, tag=private.data_api.item] ~ ~ ~
tag @e[type=minecraft:item, tag=private.data_api.item] remove private.data_api.item

# Close
data remove storage data_api:private drop_items.drop[0]
execute if data storage data_api:private drop_items.drop[0] run function data_api:command/drop_items_loop