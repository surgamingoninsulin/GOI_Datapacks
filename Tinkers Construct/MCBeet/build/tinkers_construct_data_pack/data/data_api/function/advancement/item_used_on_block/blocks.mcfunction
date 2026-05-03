#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancement
execute as @s[advancements={data_api:item_used_on_block/blocks={campfires=true}}] \
    as @e[type=minecraft:marker, tag=block.data_api.block_entity, tag=block.minecraft.campfires, distance=..6] at @s \
    if data block ~ ~ ~ Items[] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data block ~ ~ ~ Items[{Slot: 0b}] unless data entity @s data.Items[{Slot: 0b}] run data modify entity @s data.Items append from block ~ ~ ~ Items[{Slot: 0b}]', \
            'execute if data block ~ ~ ~ Items[{Slot: 1b}] unless data entity @s data.Items[{Slot: 1b}] run data modify entity @s data.Items append from block ~ ~ ~ Items[{Slot: 1b}]', \
            'execute if data block ~ ~ ~ Items[{Slot: 2b}] unless data entity @s data.Items[{Slot: 2b}] run data modify entity @s data.Items append from block ~ ~ ~ Items[{Slot: 2b}]', \
            'execute if data block ~ ~ ~ Items[{Slot: 3b}] unless data entity @s data.Items[{Slot: 3b}] run data modify entity @s data.Items append from block ~ ~ ~ Items[{Slot: 3b}]']}

# Close
advancement revoke @s only data_api:item_used_on_block/blocks