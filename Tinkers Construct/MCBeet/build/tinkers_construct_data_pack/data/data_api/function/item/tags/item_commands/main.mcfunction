#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add private.data_api.user
scoreboard objectives add private.data_api.item_commands dummy
$data modify storage data_api:private item_commands.trigger set value "$(trigger)"

# Summon Item
summon minecraft:item ~ -100 ~ {\
    Item: {\
        id: "minecraft:stone", \
        components: {"minecraft:custom_data": {"data_api:command_on_item": true}}}, \
    Tags: ["item.copy", "private.data_api.target"]}
$item replace entity @n[type=minecraft:item, tag=private.data_api.target] contents from $(type) $(target) $(slot)
execute if data entity @n[type=minecraft:item, tag=private.data_api.target] Item.components."minecraft:custom_data"{"data_api:command_on_item": true} run kill @n[type=minecraft:item, tag=private.data_api.target]

# Prepare Data
$data modify storage data_api:private item_commands.inputs append from entity @n[type=minecraft:item, tag=private.data_api.target] Item.components."minecraft:custom_data".item_commands[{trigger: "$(trigger)"}]
data modify storage data_api:private item_commands.command_data set from entity @n[type=minecraft:item, tag=private.data_api.target] Item.components."minecraft:custom_data".item_command_data
execute as @s[scores={item.data_api.dropped_item=2..}] \
    if data storage data_api:private item_commands.inputs[0] \
    if data entity @s Item.components."minecraft:custom_data"{item_commands: [{on_ground: true, trigger: "dropped_item"}]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=item_command.on_ground] run data remove storage data_api:private item_commands.inputs', \
            'execute as @s[nbt={OnGround: true}, tag=item_command.on_ground] run data modify storage data_api:private item_commands.inputs append from entity @s Item.components.\"minecraft:custom_data\".item_commands[{on_ground: true, trigger: \"dropped_item\"}]', \
            'execute as @s[nbt=!{OnGround: true}] run data remove storage data_api:private item_commands.inputs[{on_ground: true}]', \
            'execute as @s[nbt=!{OnGround: true}] run scoreboard players set @s item.data_api.dropped_item 1', \
            'execute as @s[nbt=!{OnGround: true}] run tag @s add item_command.on_ground']}
$execute if data storage data_api:private item_commands.inputs[0] run data modify storage data_api:private item_commands.inputs[{}].item_slot set value "$(slot)"

# Function
execute if data storage data_api:private item_commands.inputs[0] \
    as @n[type=minecraft:item, tag=private.data_api.target] \
    run function data_api:item/tags/item_commands/main_loop with storage data_api:private item_commands.inputs[0]
tag @s remove private.data_api.passed
execute as @n[type=minecraft:item, tag=private.data_api.target, tag=private.data_api.passed] run function data_api:item/tags/item_command_data/main

# Output Data
$item replace $(type) $(target) $(slot) from entity @n[type=minecraft:item, tag=private.data_api.target, tag=item.copy] contents
$execute unless entity @n[type=minecraft:item, tag=private.data_api.target] run item replace $(type) $(target) $(slot) with minecraft:air

# Close
data remove storage data_api:private item_commands
kill @e[type=minecraft:item, tag=private.data_api.target]
scoreboard objectives remove private.data_api.item_commands
tag @e remove private.data_api.target
tag @s remove private.data_api.user