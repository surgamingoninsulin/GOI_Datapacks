#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Effect
effect clear @s minecraft:invisibility

# Close
execute on passengers run kill @s[type=#minecraft:display_entities, predicate=data_api:misc/entity/custom_mob]
tag @s remove entity.data_api.custom_mob