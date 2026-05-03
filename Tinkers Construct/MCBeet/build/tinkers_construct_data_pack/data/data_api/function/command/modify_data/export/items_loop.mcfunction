#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private export.items.query set from storage data_api:private export.items.list[0]

# Modify Data
data modify storage data_api:private export.items.test set from storage data_api:private export.items.list[0]
$data modify storage data_api:private export.items.test2 set value $(check)
data modify storage data_api:private export.items.test2.count set from storage data_api:private export.items.test.count
data modify storage data_api:private export.items.test2.Slot set from storage data_api:private export.items.test.Slot

# Function
execute store success score *test private.data_api.export run data modify storage data_api:private export.items.test set from storage data_api:private export.items.test2
execute unless score *test private.data_api.export matches 1 run function data_api:command/modify_data/export/items_macro with storage data_api:private export.items.list[0]

# Close
data remove storage data_api:private export.items.list[0]
execute unless data storage data_api:private export.items.value{count: 0} if data storage data_api:private export.items.list[0] run function data_api:command/modify_data/export/items_loop with storage data_api:private export.items