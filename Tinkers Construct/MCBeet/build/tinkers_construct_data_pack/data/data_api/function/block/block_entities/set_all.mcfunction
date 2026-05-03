#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Block
execute positioned ~ ~ ~ if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock
execute positioned ~1 ~ ~ if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock
execute positioned ~ ~1 ~ if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock
execute positioned ~ ~ ~1 if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock
execute positioned ~-1 ~ ~ if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock
execute positioned ~ ~-1 ~ if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock
execute positioned ~ ~ ~-1 if block ~ ~ ~ #data_api:block_entities run function data_api:block/block_entities/setblock