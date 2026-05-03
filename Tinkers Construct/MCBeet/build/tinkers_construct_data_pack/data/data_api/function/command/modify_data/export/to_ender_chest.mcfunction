#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private export merge value {action: "set", nbt: "EnderItems"}
$execute if data storage data_api:private export.from.id as $(ender_chest) run tag @s add private.data_api.export_ender_chest
execute unless data storage data_api:private export.from.count run data modify storage data_api:private export.from.count set value 1

# Prepare Data
execute if entity @p[tag=private.data_api.export_ender_chest] run data modify storage data_api:private export.items.check set from storage data_api:private export.from
execute if data storage data_api:private export.items run data remove storage data_api:private export.items.check.count
execute if data storage data_api:private export.items run data remove storage data_api:private export.items.check.Slot

# Modify Items
$execute if data storage data_api:private export.items as @a[tag=private.data_api.export_ender_chest] run function data_api:command/modify_data/export/items {nbt: "EnderItems", target: "$(ender_chest)", type: "entity"}

# Close
data remove storage data_api:private export.to
tag @e remove private.data_api.export_ender_chest