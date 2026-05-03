#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add init.data_api

# If Type
execute as @s[type=#minecraft:item_frames] run function data_api:entity/item/loadup
execute as @s[type=minecraft:item] run function data_api:entity/item/loadup
execute as @s[type=minecraft:villager] run function data_api:entity/villager/loadup