#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score @s entity.data_api.villager_level run data get entity @s VillagerData.level
data modify storage data_api:private villager.functions set from storage data_api:store villager_level_up

# Function
function data_api:command/run_function/from_array with storage data_api:private villager

# Close
scoreboard players reset @s[scores={entity.data_api.villager_level=5..}] entity.data_api.villager_level
data remove storage data_api:private villager