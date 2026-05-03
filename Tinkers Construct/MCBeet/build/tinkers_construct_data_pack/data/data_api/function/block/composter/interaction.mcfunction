#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute positioned ~ ~-0.5 ~ run kill @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002]

# Summon
execute if entity @p[tag=raycast.user, predicate=data_api:misc/item/tags/compostable] \
     run summon interaction ~ ~-0.501 ~ {\
         height: 1.002f, \
         Tags: ["entity.data_api.interaction", "interact.minecraft.composter"], \
         width: 1.002f}