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
    run function data_api:block/main_20t

# Objective
execute if score *debug_mode data_api matches 1 \
    as @e[predicate=data_api:misc/objective/debug_mode] \
    run function data_api:objective/settings/debug_mode

# Close
execute if score *update data_api matches 11000 run schedule function data_api:schedule_20t 1s