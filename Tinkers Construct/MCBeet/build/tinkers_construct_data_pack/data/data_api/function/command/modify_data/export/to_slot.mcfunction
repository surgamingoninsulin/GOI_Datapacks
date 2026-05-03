#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.export_item"]}

# Prepare Data
data modify entity @n[type=minecraft:item_display, tag=private.data_api.export_item] item set from storage data_api:private export.from

# Set Item
$execute if data entity @n[type=minecraft:item_display, tag=private.data_api.export_item] item.id run \
    item replace $(type) $(target) $(slot) from entity @n[type=minecraft:item_display, tag=private.data_api.export_item] contents

# Close
kill @n[type=minecraft:item_display, tag=private.data_api.export_item]