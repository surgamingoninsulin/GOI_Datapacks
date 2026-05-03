#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Block
execute if block ~ ~1 ~ minecraft:hopper[enabled=true, facing=down] positioned ~ ~1 ~ \
    if data block ~ ~ ~ Items[].components."minecraft:custom_data"{compostable: {}} \
    run function data_api:block/composter/hopper
execute if block ~ ~-1 ~ minecraft:hopper[enabled=true] \
    if data entity @s data.output \
    if block ~ ~ ~ composter[level=7] \
    run function data_api:block/composter/insert_to_hopper_macro

# Compost
execute unless entity @p[predicate=data_api:misc/item/tags/compostable, distance=..6] positioned ~ ~-0.5 ~ run kill @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002]
execute as @s[predicate=data_api:misc/block/composter_full] positioned ~ ~-0.5 ~ run kill @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002]

# Close
execute if data entity @s[tag=ping.data_api.composter_full] data.output unless predicate data_api:misc/block/composter run function data_api:block/composter/hopper_output
execute if data entity @s[tag=!ping.data_api.composter_full] data.output if predicate data_api:misc/block/composter run tag @s add ping.data_api.composter_full