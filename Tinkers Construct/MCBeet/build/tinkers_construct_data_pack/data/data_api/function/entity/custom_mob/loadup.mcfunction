#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add private.data_api.target

# Modify Data
execute on vehicle run tag @s add entity.data_api.custom_mob
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{original_name: true} on vehicle \
    if data entity @s CustomName \
    run data modify entity @n[type=#minecraft:display_entities, tag=private.data_api.target] \
        item.components."minecraft:custom_data".custom_entity_data.original_name set from entity @s CustomName
execute unless data entity @s item.components."minecraft:custom_model_data".floats run data modify entity @s item.components."minecraft:custom_model_data".floats set value [0]
execute unless data entity @s item.components."minecraft:custom_model_data".strings run data modify entity @s item.components."minecraft:custom_model_data".strings set value ["default"]

# Function
function data_api:entity/custom_mob/main
function data_api:entity/custom_mob/dye
function data_api:entity/custom_mob/name

# Close
tag @s add init.data_api.custom_mob
tag @s remove private.data_api.target