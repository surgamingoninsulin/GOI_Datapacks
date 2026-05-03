#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
execute as @n[type=minecraft:marker, tag=block.data_api.block_entity, predicate=data_api:misc/block/block_entity_update] at @s run function data_api:block/remove

# Close
execute as @n[type=minecraft:marker, tag=data.kill] at @s run function data_api:block/kill