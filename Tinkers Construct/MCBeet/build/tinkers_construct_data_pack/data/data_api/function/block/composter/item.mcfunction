#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute positioned ~ ~-0.4 ~ align xyz \
    as @n[type=minecraft:marker, tag=block.data_api.block_entity, tag=block.minecraft.composter, dx=0,dy=0,dz=0] \
    if data entity @s data.output \
    run tag @s add private.data_api.target

# Modify Data
execute as @n[type=minecraft:marker, tag=private.data_api.target] run function data_api:block/composter/validate
execute if entity @n[type=minecraft:marker, tag=private.data_api.target] run data modify entity @s Item merge from entity @n[type=minecraft:marker, tag=private.data_api.target] data.output

# Close
tag @e[type=minecraft:marker] remove private.data_api.target
data remove storage data_api:private composter