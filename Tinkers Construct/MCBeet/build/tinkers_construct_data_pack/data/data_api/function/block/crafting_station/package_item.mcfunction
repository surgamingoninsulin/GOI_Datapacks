#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private crafting_station.summon set value {\
    type: "minecraft:item", \
    position: "~ ~ ~"}
$data modify storage data_api:private crafting_station.summon.nbt.Item set from entity @s data.Items[{Slot: $(input)b}]
data remove storage data_api:private crafting_station.summon.nbt.Item.Slot

# Modify Data
execute if data storage data_api:private crafting_station.summon.nbt.Item.components."minecraft:custom_data"{temporary_data: true} \
    run data remove storage data_api:private crafting_station.summon.nbt.Item.components."minecraft:custom_data"

# Close
function data_api:command/macro/summon with storage data_api:private crafting_station.summon
tag @s remove private.data_api.delete