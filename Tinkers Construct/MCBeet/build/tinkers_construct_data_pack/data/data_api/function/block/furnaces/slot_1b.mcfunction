#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
execute if data block ~ ~ ~ Items[{Slot: 1b}].components."minecraft:custom_data"{prevent_fuel: true} run function data_api:command/return_item_from_hopper/without_top {slot: 1}

# Close
data modify entity @s data.Items.slot1 set value true