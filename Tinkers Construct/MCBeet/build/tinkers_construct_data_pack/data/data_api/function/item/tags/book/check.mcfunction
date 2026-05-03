#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute if data entity @s SelectedItem.components."minecraft:custom_data"{book: true} run scoreboard players set @s private.data_api.book 0
execute unless score @s private.data_api.book matches 0.. run scoreboard players set @s private.data_api.book 1

# Check Hand
$execute if data entity @s[scores={private.data_api.book=0}] SelectedItem.components."minecraft:custom_data"{book: true} run function data_api:item/tags/book/insert {hand: "weapon.mainhand", slot: "$(slot)"}
$execute if data entity @s[scores={private.data_api.book=1}] equipment.offhand.components."minecraft:custom_data"{book: true} run function data_api:item/tags/book/insert {hand: "weapon.offhand", slot: "$(slot)"}