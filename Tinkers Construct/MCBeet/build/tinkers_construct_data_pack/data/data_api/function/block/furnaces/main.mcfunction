#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
execute if data block ~ ~ ~ Items[] run function data_api:block/furnaces/if_items

# Unless Data
execute if data entity @s data.Items.slot0 unless data block ~ ~ ~ Items[{Slot: 0b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            "execute unless data entity @s data.RecipeUsed.output run data remove entity @s data.RecipeUsed", \
            "data remove entity @s data.Items.slot0"]}
execute if data entity @s data.Items.slot1 unless data block ~ ~ ~ Items[{Slot: 1b}] run data remove entity @s data.Items.slot1
execute if data entity @s data.Items.slot2 unless data block ~ ~ ~ Items[{Slot: 2b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            "data remove entity @s data.RecipeUsed", \
            "data remove entity @s data.Items.slot2"]}