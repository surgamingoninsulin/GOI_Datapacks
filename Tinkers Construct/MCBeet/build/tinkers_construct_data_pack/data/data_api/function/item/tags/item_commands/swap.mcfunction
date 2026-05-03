#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private item_commands.swap set from storage data_api:private item_commands.check.swap

# Prpare Scores
execute store result score *total private.data_api.item_commands run data get storage data_api:private item_commands.check.swap
execute store result score *value private.data_api.item_commands run data get storage data_api:private item_commands.command_data.swap_id

# Modify Scores
execute if entity @p[tag=private.data_api.user, predicate=minecraft:flags/is_sneaking] run scoreboard players remove *value private.data_api.item_commands 1
execute if entity @p[tag=private.data_api.user, predicate=!minecraft:flags/is_sneaking] run scoreboard players add *value private.data_api.item_commands 1

# Calculate Slot
scoreboard players remove *total private.data_api.item_commands 1
execute if score *value private.data_api.item_commands matches -1 run scoreboard players operation *value private.data_api.item_commands = *total private.data_api.item_commands
execute if score *value private.data_api.item_commands > *total private.data_api.item_commands run scoreboard players set *value private.data_api.item_commands 0
execute store result entity @s Item.components."minecraft:custom_data".item_command_data.swap_id int 1 run scoreboard players get *value private.data_api.item_commands

# Function
function data_api:item/tags/item_commands/swap_macro with entity @s Item.components."minecraft:custom_data".item_command_data