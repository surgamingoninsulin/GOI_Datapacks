#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Apply Damage
execute as @s[tag=private.data_api.passed] \
    unless entity @p[tag=private.data_api.user, gamemode=creative] \
    if data storage data_api:private item_commands.command_data.apply_damage \
    run function data_api:item/tags/item_command_data/apply_damage

# Cooldown
execute if data storage data_api:private item_commands.command_data.cooldown run data modify entity @s Item.components."minecraft:use_remainder" set from entity @s Item
execute if data storage data_api:private item_commands.command_data.cooldown run data modify entity @s Item.components."minecraft:use_remainder".count set value 1

# Remove Item
execute as @s[tag=private.data_api.passed] \
    if data storage data_api:private item_commands.command_data.remove \
    unless data storage data_api:private item_commands.command_data{remove: false} \
    run function data_api:item/tags/item_command_data/remove

# Output Data
execute if data storage data_api:private item_commands{trigger: "using_item"} run scoreboard players set @p[tag=private.data_api.user] timer.data_api.hand_cooldown 5

# Check Count
execute if data storage data_api:private item_commands{trigger: "consumed_item"} \
    unless entity @p[tag=private.data_api.user, gamemode=creative] \
    run kill @s[type=minecraft:item, nbt={Item: {count: 1}}]

# Close
tag @s remove private.data_api.pass
tag @s remove private.data_api.passed