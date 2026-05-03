#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$execute unless data entity @s Item.components."$(component)".$(tag) run data modify entity @s Item.components."$(component)".$(tag) set from entity @s Item.components."minecraft:custom_data".item_command_data.$(tag2)

# Modify Tag
$execute unless data entity @s Item.components."$(component)".$(tag) run data modify entity @s Item.components."$(component)".$(tag) set value $(value)