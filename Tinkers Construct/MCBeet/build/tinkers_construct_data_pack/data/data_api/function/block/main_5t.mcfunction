#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Crafting Station
execute as @e[type=minecraft:marker, tag=block.minecraft.crafting_station] \
    unless data entity @s data.Items[] at @s \
    unless entity @p[\
        predicate=data_api:misc/item/tags/craftable_on, \
        distance=..6] \
    positioned ~ ~-0.5 ~ \
    run kill @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002]