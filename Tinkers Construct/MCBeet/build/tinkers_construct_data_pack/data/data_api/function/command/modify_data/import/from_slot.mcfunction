#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.import_item"]}

# Set Item
$item replace entity @n[type=minecraft:item_display, tag=private.data_api.import_item] contents from $(type) $(target) $(slot)

# Output Data
data modify storage data_api:private import.from set from entity @n[type=minecraft:item_display, tag=private.data_api.import_item] item

# Close
kill @e[type=minecraft:item_display, tag=private.data_api.import_item]