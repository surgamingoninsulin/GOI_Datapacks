#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add private.data_api.bucket_user

# Prepare Data
execute as @e[type=#minecraft:display_entities, nbt={item: {components: {"minecraft:custom_data": {custom_entity_data: {}}}}}] \
    if data entity @s item.components."minecraft:custom_data".custom_entity_data.bucket \
    run tag @s add private.data_api.bucket

# Function
execute as @e[type=#minecraft:display_entities, tag=private.data_api.bucket] at @s run function data_api:entity/custom_mob/main

# Modify Data
execute as @e[type=#minecraft:display_entities, tag=private.data_api.bucket, tag=ping.data_api.dead, tag=!ping.data_api.vehicle] run function data_api:entity/custom_mob/dead

# Close
tag @e[type=#minecraft:display_entities] remove private.data_api.bucket

tag @s remove private.data_api.bucket_user
