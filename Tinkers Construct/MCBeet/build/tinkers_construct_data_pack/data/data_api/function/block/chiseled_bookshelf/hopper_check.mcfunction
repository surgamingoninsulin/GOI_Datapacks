#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
tag @s add private.data_api.check

# If Data
execute as @s[tag=private.data_api.check] \
    if block ~ ~1 ~ minecraft:hopper[enabled=true, facing=down] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] if data block ~ ~1 ~ Items[{Slot: 0b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~1 ~", slot: 0}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~1 ~ Items[{Slot: 1b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~1 ~", slot: 1}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~1 ~ Items[{Slot: 2b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~1 ~", slot: 2}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~1 ~ Items[{Slot: 3b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~1 ~", slot: 3}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~1 ~ Items[{Slot: 4b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~1 ~", slot: 4}']}
execute as @s[tag=private.data_api.check] \
    if block ~ ~ ~-1 minecraft:hopper[enabled=true, facing=south] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~-1 Items[{Slot: 0b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~-1", slot: 0}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~-1 Items[{Slot: 1b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~-1", slot: 1}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~-1 Items[{Slot: 2b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~-1", slot: 2}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~-1 Items[{Slot: 3b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~-1", slot: 3}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~-1 Items[{Slot: 4b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~-1", slot: 4}']}
execute as @s[tag=private.data_api.check] \
    if block ~ ~ ~1 minecraft:hopper[enabled=true, facing=north] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~1 Items[{Slot: 0b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~1", slot: 0}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~1 Items[{Slot: 1b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~1", slot: 1}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~1 Items[{Slot: 2b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~1", slot: 2}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~1 Items[{Slot: 3b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~1", slot: 3}', \
            'execute as @s[tag=private.data_api.check] if data block ~ ~ ~1 Items[{Slot: 4b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~ ~ ~1", slot: 4}']}
execute as @s[tag=private.data_api.check] \
    if block ~-1 ~ ~ minecraft:hopper[enabled=true, facing=east] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] if data block ~-1 ~ ~ Items[{Slot: 0b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~-1 ~ ~", slot: 0}', \
            'execute as @s[tag=private.data_api.check] if data block ~-1 ~ ~ Items[{Slot: 1b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~-1 ~ ~", slot: 1}', \
            'execute as @s[tag=private.data_api.check] if data block ~-1 ~ ~ Items[{Slot: 2b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~-1 ~ ~", slot: 2}', \
            'execute as @s[tag=private.data_api.check] if data block ~-1 ~ ~ Items[{Slot: 3b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~-1 ~ ~", slot: 3}', \
            'execute as @s[tag=private.data_api.check] if data block ~-1 ~ ~ Items[{Slot: 4b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~-1 ~ ~", slot: 4}']}
execute as @s[tag=private.data_api.check] \
    if block ~1 ~ ~ minecraft:hopper[enabled=true, facing=west] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] if data block ~1 ~ ~ Items[{Slot: 0b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~1 ~ ~", slot: 0}', \
            'execute as @s[tag=private.data_api.check] if data block ~1 ~ ~ Items[{Slot: 1b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~1 ~ ~", slot: 1}', \
            'execute as @s[tag=private.data_api.check] if data block ~1 ~ ~ Items[{Slot: 2b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~1 ~ ~", slot: 2}', \
            'execute as @s[tag=private.data_api.check] if data block ~1 ~ ~ Items[{Slot: 3b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~1 ~ ~", slot: 3}', \
            'execute as @s[tag=private.data_api.check] if data block ~1 ~ ~ Items[{Slot: 4b}] run function data_api:block/chiseled_bookshelf/insert_from_hopper {pos: "~1 ~ ~", slot: 4}']}

# Close
data remove storage data_api:private chiseled_bookshelf
tag @s remove private.data_api.check