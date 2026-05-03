#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
$execute unless data entity @s equipment.head.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run data remove storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].head
$execute unless data entity @s equipment.chest.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run data remove storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].chest
$execute unless data entity @s equipment.legs.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run data remove storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].legs
$execute unless data entity @s equipment.feet.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run data remove storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].feet
$execute unless data entity @s equipment.offhand.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run data remove storage data_api:store item_commands.equipped_item[{UUID: $(UUID)}].offhand

# Close
execute unless data entity @s equipment.head.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s remove equipped_item.head
execute unless data entity @s equipment.chest.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s remove equipped_item.chest
execute unless data entity @s equipment.legs.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s remove equipped_item.legs
execute unless data entity @s equipment.feet.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s remove equipped_item.feet
execute unless data entity @s equipment.offhand.components."minecraft:custom_data"{item_commands: [{trigger: "equipped_item"}]} run tag @s remove equipped_item.offhand
execute as @s[tag=!equipped_item.head, tag=!equipped_item.chest, tag=!equipped_item.legs, tag=!equipped_item.feet, tag=!equipped_item.offhand] run tag @s remove item_commands.equipped_item