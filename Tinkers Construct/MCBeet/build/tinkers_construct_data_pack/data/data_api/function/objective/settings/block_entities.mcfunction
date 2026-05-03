#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Compostable
execute if items entity @s weapon.* *[minecraft:custom_data~{compostable: {}}] \
    run function data_api:command/raycast/on_block {\
        command: "execute if block ~ ~ ~ minecraft:composter \
            align xyz positioned ~0.5 ~0.5 ~0.5 \
            as @n[type=minecraft:marker, distance=..0.1, tag=block.data_api.block_entity, tag=block.minecraft.composter, predicate=!data_api:misc/block/composter_full] \
            positioned ~ ~-0.5 ~ \
            unless entity @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002] at @s \
            run function data_api:block/composter/interaction", \
        distance: 7}

# Craftable On
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{craftable_on: {}}] \
    run function data_api:command/raycast/on_block {\
        command: "execute if block ~ ~ ~ #data_api:block_entities_crafters \
            align xyz positioned ~0.5 ~0.5 ~0.5 \
            as @n[type=minecraft:marker, distance=..0.1, tag=block.minecraft.crafting_station] \
            positioned ~ ~-0.5 ~ \
            unless entity @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002] at @s \
            run function data_api:block/crafting_station/main with entity @s data", \
        distance: 7}