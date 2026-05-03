#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.custom_mob dummy
data modify storage data_api:private name set from entity @s item.components."minecraft:custom_data".custom_entity_data.original_name
tag @s add private.data_api.target

# If Score
execute store result score *dummy private.data_api.custom_mob on vehicle \
    if data entity @s CustomName \
    run data modify storage data_api:private name set from entity @s CustomName
execute if score *dummy private.data_api.custom_mob matches 1 on vehicle \
    run data modify entity @n[type=#minecraft:display_entities, tag=private.data_api.target] CustomName set from entity @s CustomName
execute if score *dummy private.data_api.custom_mob matches 1 run data modify entity @s CustomNameVisible set value true

# Close
data remove storage data_api:private name
scoreboard objectives remove private.data_api.custom_mob
tag @s remove private.data_api.target