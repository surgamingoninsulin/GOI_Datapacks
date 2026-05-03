#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.on_storage dummy

# Modify Scores
$execute store result score *head private.data_api.on_storage run data modify storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].head set from entity @s equipment.head
$execute store result score *chest private.data_api.on_storage run data modify storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].chest set from entity @s equipment.chest
$execute store result score *legs private.data_api.on_storage run data modify storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].legs set from entity @s equipment.legs
$execute store result score *feet private.data_api.on_storage run data modify storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].feet set from entity @s equipment.feet
$execute store result score *offhand private.data_api.on_storage run data modify storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].offhand set from entity @s equipment.offhand

# Function
execute if score *head private.data_api.on_storage matches 1 if data entity @s equipment.head.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run function data_api:item/tags/item_commands/main {target: "@s", trigger: "equipped_item", type: "entity", slot: "armor.head"}
execute if score *chest private.data_api.on_storage matches 1 if data entity @s equipment.chest.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run function data_api:item/tags/item_commands/main {target: "@s", trigger: "equipped_item", type: "entity", slot: "armor.chest"}
execute if score *legs private.data_api.on_storage matches 1 if data entity @s equipment.legs.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run function data_api:item/tags/item_commands/main {target: "@s", trigger: "equipped_item", type: "entity", slot: "armor.legs"}
execute if score *feet private.data_api.on_storage matches 1 if data entity @s equipment.feet.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run function data_api:item/tags/item_commands/main {target: "@s", trigger: "equipped_item", type: "entity", slot: "armor.feet"}
execute if score *offhand private.data_api.on_storage matches 1 if data entity @s equipment.offhand.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run function data_api:item/tags/item_commands/main {target: "@s", trigger: "equipped_item", type: "entity", slot: "weapon.offhand"}

# Modify Data
tag @s add item_commands.equipped_item
execute if data entity @s equipment.head.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s add equipped_item.head
execute if data entity @s equipment.chest.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s add equipped_item.chest
execute if data entity @s equipment.legs.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s add equipped_item.legs
execute if data entity @s equipment.feet.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s add equipped_item.feet
execute if data entity @s equipment.offhand.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s add equipped_item.offhand
execute as @s[tag=!equipped_item.head, tag=!equipped_item.chest, tag=!equipped_item.legs, tag=!equipped_item.feet, tag=!equipped_item.offhand] run tag @s remove item_commands.equipped_item

# Close
scoreboard objectives remove private.data_api.on_storage