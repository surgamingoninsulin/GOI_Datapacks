#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private export merge value {action: "set", nbt: "Items"}
$function data_api:command/macro/_ {command: 'execute if data storage data_api:private export.from.id as $(container) run tag @s add private.data_api.export_entity'}
execute unless data storage data_api:private export.from.count run data modify storage data_api:private export.from.count set value 1

# Prepare Data
$function data_api:command/macro/_ {command: 'execute if data block $(container) Items run data modify storage data_api:private export.items.check set from storage data_api:private export.from'}
$function data_api:command/macro/_ {command: 'execute if data entity $(container) Items run data modify storage data_api:private export.items.check set from storage data_api:private export.from'}
execute if data storage data_api:private export.items run data remove storage data_api:private export.items.check.count
execute if data storage data_api:private export.items run data remove storage data_api:private export.items.check.Slot

# Modify Items
$execute if data storage data_api:private export.items unless entity @e[type=!minecraft:player, tag=private.data_api.export_entity] run function data_api:command/macro/_ {command: 'execute unless block $(container) #minecraft:chests run function data_api:command/modify_data/export/items {nbt: "Items", target: "$(container)", type: "block"}'}
$execute if data storage data_api:private export.items as @e[type=!minecraft:player, tag=private.data_api.export_entity] if data entity @s Items run function data_api:command/modify_data/export/items {nbt: "Items", target: "$(container)", type: "entity"}

# Chests
$execute if data storage data_api:private export.items run function data_api:command/macro/_ {command: 'execute positioned $(container) if data block ~ ~ ~ Items if block ~ ~ ~ #minecraft:chests run function data_api:command/modify_data/export/to_chest'}

# Close
data remove storage data_api:private export.to
tag @e remove private.data_api.export_entity