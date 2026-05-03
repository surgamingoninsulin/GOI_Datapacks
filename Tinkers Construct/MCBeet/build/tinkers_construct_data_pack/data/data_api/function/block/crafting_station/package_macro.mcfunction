#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private crafting_station.item set from entity @s data.Items[{Slot: $(input)b}]
$data modify storage data_api:private crafting_station.item.Slot set value $(output)b

# Modify Data
execute if data storage data_api:private crafting_station.item.components."minecraft:custom_data"{temporary_data: true} \
    run data remove storage data_api:private crafting_station.item.components."minecraft:custom_data"

# Close
$item replace block ~ ~ ~ container.$(output) with minecraft:stone
$data modify block ~ ~ ~ Items[{Slot: $(output)b}] set from storage data_api:private crafting_station.item
tag @s remove private.data_api.delete