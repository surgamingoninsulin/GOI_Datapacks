#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Slot:4b
$execute as @s[tag=private.data_api.check] \
    unless data block $(pos) Items[{Slot: 4b}] \
    run function data_api:command/return_item_from_hopper/insert {hopper_slot: "4", pos: "$(pos)", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] \
    if data block $(pos) Items[{Slot: 4b}] \
    run function data_api:command/return_item_from_hopper/insert_with_item {hopper_slot: "4", pos: "$(pos)", slot: "$(slot)"}

# Slot:3b
$execute as @s[tag=private.data_api.check] \
    unless data block $(pos) Items[{Slot: 3b}] \
    run function data_api:command/return_item_from_hopper/insert {hopper_slot: "3", pos: "$(pos)", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] \
    if data block $(pos) Items[{Slot: 3b}] \
    run function data_api:command/return_item_from_hopper/insert_with_item {hopper_slot: "3", pos: "$(pos)", slot: "$(slot)"}

# Slot:2b
$execute as @s[tag=private.data_api.check] \
    unless data block $(pos) Items[{Slot: 2b}] \
    run function data_api:command/return_item_from_hopper/insert {hopper_slot: "2", pos: "$(pos)", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] \
    if data block $(pos) Items[{Slot: 2b}] \
    run function data_api:command/return_item_from_hopper/insert_with_item {hopper_slot: "2", pos: "$(pos)", slot: "$(slot)"}

# Slot:1b
$execute as @s[tag=private.data_api.check] \
    unless data block $(pos) Items[{Slot: 1b}] \
    run function data_api:command/return_item_from_hopper/insert {hopper_slot: "1", pos: "$(pos)", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] \
    if data block $(pos) Items[{Slot: 1b}] \
    run function data_api:command/return_item_from_hopper/insert_with_item {hopper_slot: "1", pos: "$(pos)", slot: "$(slot)"}

# Slot:0b
$execute as @s[tag=private.data_api.check] \
    unless data block $(pos) Items[{Slot: 0b}] \
    run function data_api:command/return_item_from_hopper/insert {hopper_slot: "0", pos: "$(pos)", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] \
    if data block $(pos) Items[{Slot: 0b}] \
    run function data_api:command/return_item_from_hopper/insert_with_item {hopper_slot: "0", pos: "$(pos)", slot: "$(slot)"}