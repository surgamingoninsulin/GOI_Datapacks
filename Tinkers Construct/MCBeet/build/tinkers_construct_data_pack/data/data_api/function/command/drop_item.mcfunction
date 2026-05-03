#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private drop_item merge value {\
    type: "minecraft:item", \
    position: "~ ~ ~", \
    nbt: {PickupDelay: $(pickup_delay)}}
execute store result storage data_api:private drop_item.nbt.PickupDelay int 1 run data get storage data_api:private drop_item.nbt.PickupDelay

# Prepare Data
$function data_api:command/modify_data/import {\
    from: {\
        slot: '$(slot)', \
        target: '$(target)', \
        type: '$(type)'}, \
    to: {\
        nbt: "drop_item.nbt.Item", \
        target: "data_api:private", \
        type: "storage"}}
execute if data storage data_api:private drop_item.nbt{PickupDelay: 0} run data modify storage data_api:private drop_item.nbt.PickupDelay set value 0
execute if data storage data_api:private drop_item.nbt{PickupDelay: 1} run data modify storage data_api:private drop_item.nbt.PickupDelay set value 40

# Function
execute if data storage data_api:private drop_item.nbt.Item run function data_api:command/macro/summon with storage data_api:private drop_item

# Close
$item replace $(type) $(target) $(slot) with minecraft:air
data remove storage data_api:private drop_item