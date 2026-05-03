#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add item.user
summon minecraft:item ~ -100 ~ {\
    Item: {\
        id: "minecraft:stone", \
        components: {\
            "minecraft:custom_data": {"data_api:command_on_item": true}}}, \
    Tags: ["private.data_api.item", "item.target", "item.copy"]}
$item replace entity @n[type=minecraft:item, tag=private.data_api.item] contents from $(type) $(target) $(slot)

# Command
execute if data entity @n[type=minecraft:item, tag=private.data_api.item] Item.components."minecraft:custom_data"{"data_api:command_on_item": true} run kill @n[type=minecraft:item, tag=private.data_api.item]
$execute as @n[type=minecraft:item, tag=private.data_api.item] run $(command)

# Modify Data
$item replace $(type) $(target) $(slot) from entity @n[type=minecraft:item, tag=private.data_api.item, tag=item.copy] contents
$execute unless entity @n[type=minecraft:item, tag=private.data_api.item] run item replace $(type) $(target) $(slot) with minecraft:air

# Close
kill @e[type=minecraft:item, tag=private.data_api.item]
tag @s remove item.user