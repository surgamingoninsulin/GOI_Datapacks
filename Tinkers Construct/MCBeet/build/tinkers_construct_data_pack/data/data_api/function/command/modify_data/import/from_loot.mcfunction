#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.loot"]}

# Modify Data
$loot replace entity @n[type=minecraft:item_display, tag=private.data_api.loot] contents loot $(loot)
data modify storage data_api:private import.from set from entity @n[type=minecraft:item_display, tag=private.data_api.loot] item

# Close
kill @e[type=minecraft:item_display, tag=private.data_api.loot]