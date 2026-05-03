#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancement
execute if score *block_entities data_api matches 1 \
    as @s[advancements={data_api:placed_block/blocks={block_entities=true}}] \
    run function data_api:command/raycast/on_block {\
        command: "function data_api:block/block_entities/set_all", \
        distance: 10}

# Close
advancement revoke @s only data_api:placed_block/blocks