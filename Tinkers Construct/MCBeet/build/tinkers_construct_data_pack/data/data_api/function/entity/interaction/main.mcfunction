#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute as @e[type=minecraft:interaction, tag=entity.data_api.interaction] if data entity @s interaction run tag @s add private.data_api.target

# If Entity
execute if entity @e[\
        type=minecraft:interaction, \
        tag=interact.minecraft.composter,tag=private.data_api.target] \
    run function data_api:item/tags/compostable/main
execute if entity @e[\
        type=minecraft:interaction, \
        tag=interact.minecraft.crafting_station,tag=private.data_api.target] \
    run function data_api:block/crafting_station/interact

# Close
execute as @e[type=minecraft:interaction, tag=private.data_api.target] run data remove entity @s interaction
tag @e[type=minecraft:interaction, tag=private.data_api.target] remove private.data_api.target