#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private crafting_station.functions set from storage data_api:store item_tags

# Modify Data
data modify entity @s Item.components."minecraft:custom_data".id set from entity @s Item.id
data modify entity @s Item.components."minecraft:custom_data" merge value {\
    temporary_data: true, \
    pack: "mojang:minecraft"}

# Function
function data_api:command/run_function/from_array with storage data_api:private crafting_station