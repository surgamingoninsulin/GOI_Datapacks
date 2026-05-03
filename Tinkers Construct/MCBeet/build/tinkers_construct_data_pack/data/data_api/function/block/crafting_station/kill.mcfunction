#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
execute if data entity @s data.Items[0] run function data_api:block/crafting_station/package with entity @s data

# Close
execute positioned ~ ~-0.5 ~ run kill @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002]
kill @e[type=minecraft:item_display, tag=craft.item, distance=..0.4]