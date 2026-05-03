#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
execute as @s[tag=!ping.data_api.vehicle] run data modify entity @s item.components."minecraft:custom_data".custom_entity_data.timer set value 20
data modify entity @s item.components."minecraft:custom_data".model.dead set value true

# Bucketing
execute as @p[tag=private.data_api.bucket_user] at @s \
    run function data_api:command/run_command/on_inventory {\
        command: 'execute if items entity @s contents #minecraft:fish_buckets unless data entity @s Item.components."minecraft:custom_data"{fish_bucket: true} run function data_api:entity/custom_mob/bucket_give'}

# Close
tag @s add init.data_api.custom_mob_death