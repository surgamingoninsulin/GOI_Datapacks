#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Bookshelves
execute as @e[type=minecraft:marker, tag=block.data_api.block_entity, tag=block.minecraft.chiseled_bookshelf] at @s run function data_api:block/chiseled_bookshelf/main

# Composting
execute as @e[type=minecraft:marker, tag=block.data_api.block_entity, tag=block.minecraft.composter] at @s run function data_api:block/composter/main

# Smelting
execute as @e[type=minecraft:marker, tag=block.data_api.block_entity, tag=block.minecraft.campfires] at @s if block ~ ~ ~ #minecraft:campfires[lit=true] run function data_api:block/campfires/main
execute as @e[type=minecraft:marker, tag=block.data_api.block_entity, tag=block.minecraft.furnaces] at @s run function data_api:block/furnaces/main