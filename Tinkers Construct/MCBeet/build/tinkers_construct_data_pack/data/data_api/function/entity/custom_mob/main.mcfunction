#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add ping.data_api.model

# Function
execute on vehicle run function data_api:entity/custom_mob/vehicle

# Modify Data
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{animate: true} run function data_api:entity/custom_mob/animate
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data.track[0] \
    unless data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["color"]} \
    run function data_api:entity/custom_mob/track
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data.track[1] \
    if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["color"]} \
    run function data_api:entity/custom_mob/track

# Ping Vehicle
tag @s[tag=!ping.data_api.alive] add ping.data_api.dead
tag @s[tag=!ping.data_api.dead] remove ping.data_api.vehicle

# Close
tag @s remove ping.data_api.alive
tag @s remove ping.data_api.custom_mob
tag @s remove ping.data_api.model