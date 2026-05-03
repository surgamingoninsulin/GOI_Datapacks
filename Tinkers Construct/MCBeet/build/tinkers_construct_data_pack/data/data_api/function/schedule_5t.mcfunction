#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Block
execute if score *block_entities data_api matches 1 \
    if entity @n[type=minecraft:marker, tag=block.data_api.block_entity] \
    run function data_api:block/main_5t

# Entity
execute as @n[type=minecraft:villager, predicate=data_api:misc/entity/villager_level_up] run function data_api:entity/villager/level_up

# Item
execute as @a[predicate=data_api:misc/item/tags/item_commands/tick] at @s run function data_api:item/tags/item_commands/on_inventory {trigger: "tick"}

# Objective
execute if score *block_entities data_api matches 1 \
    as @a[predicate=data_api:misc/item/tags/update_interaction] at @s \
    run function data_api:objective/settings/block_entities

# Close
execute if score *update data_api matches 11000 run schedule function data_api:schedule_5t 5t