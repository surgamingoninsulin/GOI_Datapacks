#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$execute as $(target) as @s[type=minecraft:player] \
    unless data storage data_api:private drop_items{nbt: "SelectedItem"} \
    if data entity @s $(nbt) \
    run function data_api:command/modify_data/player {\
        action: "set", \
        nbt: '$(nbt)', \
        value: "[]"}