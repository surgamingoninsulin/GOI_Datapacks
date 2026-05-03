#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.insert_item dummy

# Check Item
$data modify storage data_api:private insert_item set from block $(pos) Items[{Slot: $(hopper_slot)b}]
$data modify storage data_api:private insert_item.count set from block ~ ~ ~ Items[{Slot: $(slot)b}].count
$data modify storage data_api:private insert_item.Slot set from block ~ ~ ~ Items[{Slot: $(slot)b}].Slot
$execute store result score *bool private.data_api.insert_item run data modify storage data_api:private insert_item set from block ~ ~ ~ Items[{Slot: $(slot)b}]

# If Score
$execute if score *bool private.data_api.insert_item matches 0 \
    run function data_api:command/return_item_from_hopper/insert_with_item_macro {\
        hopper_slot: "$(hopper_slot)", \
        pos: "$(pos)", \
        slot: "$(slot)"}

# Close
scoreboard objectives remove private.data_api.insert_item
data remove storage data_api:private insert_item