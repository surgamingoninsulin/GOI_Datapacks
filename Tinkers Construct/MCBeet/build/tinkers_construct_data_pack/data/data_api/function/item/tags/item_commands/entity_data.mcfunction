#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private item_commands.entity_data set value {action: "set", nbt: "{}"}
data modify storage data_api:private item_commands.entity_data.value set from storage data_api:private item_commands.check.entity_data

# Advancement
advancement grant @p[tag=private.data_api.user] only data_api:player_interacted_with_entity/custom_mob dyes
advancement grant @p[tag=private.data_api.user] only data_api:player_interacted_with_entity/custom_mob name_tag

# Modify Data
execute as @e[type=!minecraft:player, tag=private.data_api.operator] run data modify entity @s {} merge from storage data_api:private item_commands.check.entity_data

# Function
execute as @a[tag=private.data_api.operator] run function data_api:command/modify_data/player with storage data_api:private item_commands.entity_data