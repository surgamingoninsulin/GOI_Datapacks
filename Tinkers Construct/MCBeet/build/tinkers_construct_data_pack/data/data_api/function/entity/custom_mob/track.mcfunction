#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Set State
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["state"]} \
    on vehicle if data entity @s state \
    run data modify entity @n[type=minecraft:item_display, tag=ping.data_api.model] item.components."minecraft:custom_model_data".strings[0] set string entity @s state

# Set Variant
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["variant"]} \
    on vehicle if data entity @s variant \
    run data modify entity @n[type=minecraft:item_display, tag=ping.data_api.model] item.components."minecraft:custom_model_data".strings[0] set string entity @s variant
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["variant"]} \
    on vehicle if data entity @s Variant \
    run data modify entity @n[type=minecraft:item_display, tag=ping.data_api.model] item.components."minecraft:custom_model_data".strings[0] set string entity @s Variant

# Set Type
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["type"]} \
    on vehicle if data entity @s Type \
    run data modify entity @n[type=minecraft:item_display, tag=ping.data_api.model] item.components."minecraft:custom_model_data".strings[0] set string entity @s Type