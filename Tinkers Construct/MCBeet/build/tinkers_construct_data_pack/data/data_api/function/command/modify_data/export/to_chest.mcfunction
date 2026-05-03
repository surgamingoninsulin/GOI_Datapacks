#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute if block ~ ~ ~ #minecraft:chests[type=single] run function data_api:command/modify_data/export/items {nbt: "Items", target: "~ ~ ~", type: "block"}
execute if block ~ ~ ~ #minecraft:chests[type=right] run function data_api:command/modify_data/export/items {nbt: "Items", target: "~ ~ ~", type: "block"}
execute unless data storage data_api:private export.from.count run data modify storage data_api:private export.from.count set value 1

# Left Redirect
execute if block ~ ~ ~ #minecraft:chests[facing=east, type=left] positioned ~ ~ ~1 if block ~ ~ ~ #minecraft:chests[facing=east, type=right] run function data_api:command/modify_data/export/to_chest
execute if block ~ ~ ~ #minecraft:chests[facing=north, type=left] positioned ~1 ~ ~ if block ~ ~ ~ #minecraft:chests[facing=north, type=right] run function data_api:command/modify_data/export/to_chest
execute if block ~ ~ ~ #minecraft:chests[facing=west, type=left] positioned ~ ~ ~-1 if block ~ ~ ~ #minecraft:chests[facing=west, type=right] run function data_api:command/modify_data/export/to_chest
execute if block ~ ~ ~ #minecraft:chests[facing=south, type=left] positioned ~-1 ~ ~ if block ~ ~ ~ #minecraft:chests[facing=south, type=right] run function data_api:command/modify_data/export/to_chest

# Right Redirect
execute unless data storage data_api:private export.items.value{count: 0} if block ~ ~ ~ #minecraft:chests[facing=east, type=right] positioned ~ ~ ~-1 if block ~ ~ ~ #minecraft:chests[facing=east, type=left] run function data_api:command/modify_data/export/items {nbt: "Items", target: "~ ~ ~", type: "block"}
execute unless data storage data_api:private export.items.value{count: 0} if block ~ ~ ~ #minecraft:chests[facing=north, type=right] positioned ~-1 ~ ~ if block ~ ~ ~ #minecraft:chests[facing=north, type=left] run function data_api:command/modify_data/export/items {nbt: "Items", target: "~ ~ ~", type: "block"}
execute unless data storage data_api:private export.items.value{count: 0} if block ~ ~ ~ #minecraft:chests[facing=west, type=right] positioned ~ ~ ~1 if block ~ ~ ~ #minecraft:chests[facing=west, type=left] run function data_api:command/modify_data/export/items {nbt: "Items", target: "~ ~ ~", type: "block"}
execute unless data storage data_api:private export.items.value{count: 0} if block ~ ~ ~ #minecraft:chests[facing=south, type=right] positioned ~1 ~ ~ if block ~ ~ ~ #minecraft:chests[facing=south, type=left] run function data_api:command/modify_data/export/items {nbt: "Items", target: "~ ~ ~", type: "block"}