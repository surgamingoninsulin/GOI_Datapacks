#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify entity @s item.components."minecraft:custom_data".model merge value {\
    crouching: false, \
    dead: false, \
    hurt: false, \
    moving: false, \
    on_ground: false, \
    sitting: false, \
    sleeping: false}

# Modify Data
execute if predicate data_api:misc/entity/custom_mob/crouching run data modify entity @s item.components."minecraft:custom_data".model.crouching set value true
execute if predicate data_api:misc/entity/custom_mob/hurt run data modify entity @s item.components."minecraft:custom_data".model.hurt set value true
execute if predicate data_api:misc/entity/custom_mob/moving run data modify entity @s item.components."minecraft:custom_data".model.moving set value true
execute if predicate data_api:misc/entity/custom_mob/on_ground run data modify entity @s item.components."minecraft:custom_data".model.on_ground set value true
execute if predicate data_api:misc/entity/custom_mob/sitting run data modify entity @s item.components."minecraft:custom_data".model.sitting set value true
execute if predicate data_api:misc/entity/custom_mob/sleeping run data modify entity @s item.components."minecraft:custom_data".model.sleeping set value true