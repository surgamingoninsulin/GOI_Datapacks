#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute as @n[type=#minecraft:display_entities, \
        predicate=data_api:misc/entity/custom_mob, \
        tag=!init.data_api.custom_mob] \
    run function data_api:entity/custom_mob/loadup
execute unless entity @n[type=#minecraft:display_entities, tag=ping.data_api.custom_mob] \
    as @a at @s \
    positioned ^ ^ ^7 \
    run tag @e[type=#minecraft:display_entities, \
        tag=!private.data_api.dead, \
        predicate=data_api:misc/entity/custom_mob, \
        distance=..8] \
    add ping.data_api.custom_mob

# Modify Data
execute as @e[\
        type=#minecraft:display_entities, \
        tag=ping.data_api.custom_mob,tag=!ping.data_api.dead, \
        limit=10] at @s \
    run function data_api:entity/custom_mob/main

# Close
execute as @e[type=#minecraft:display_entities, tag=ping.data_api.dead] run function data_api:entity/custom_mob/dead