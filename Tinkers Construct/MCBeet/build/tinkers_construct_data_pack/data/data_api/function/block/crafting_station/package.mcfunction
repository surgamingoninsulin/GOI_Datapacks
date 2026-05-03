#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$execute if block ~ ~ ~ $(id) run tag @s add private.data_api.run
execute as @s[tag=private.data_api.run] \
    run setblock ~ ~ ~ minecraft:barrel[facing=up]{\
        CustomName: {\
            fallback: "Item Recovery", \
            translate: "block.data_api.block_entity.item_recovery"}}

# If Data
$execute as @s[tag=private.data_api.run] run data modify block ~ ~ ~ Items[{Slot: 0b}] set value {id:"$(id)"}
execute as @s[tag=private.data_api.run] \
    if data entity @s data.Items[{Slot: 0b}] \
    run function data_api:block/crafting_station/package_macro {\
        input: 0, \
        output: 1}
execute as @s[tag=private.data_api.run] \
    if data entity @s data.Items[{Slot: 1b}] \
    run function data_api:block/crafting_station/package_macro {\
        input: 1, \
        output: 2}
execute as @s[tag=private.data_api.run] \
    if data entity @s data.Items[{Slot: 2b}] \
    run function data_api:block/crafting_station/package_macro {\
        input: 2, \
        output: 3}

# Unless Data
execute as @s[tag=!private.data_api.run] \
    if data entity @s data.Items[{Slot: 0b}] \
    run function data_api:block/crafting_station/package_item {\
        input: 0, \
        output: 1}
execute as @s[tag=!private.data_api.run] \
    if data entity @s data.Items[{Slot: 1b}] \
    run function data_api:block/crafting_station/package_item {\
        input: 1, \
        output: 2}
execute as @s[tag=!private.data_api.run] \
    if data entity @s data.Items[{Slot: 2b}] \
    run function data_api:block/crafting_station/package_item {\
        input: 2, \
        output: 3}

# Close
data remove storage data_api:private crafting_station
tag @s remove private.data_api.run