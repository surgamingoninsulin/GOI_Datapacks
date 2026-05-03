#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute if data block ~ ~ ~ Items[] unless data block ~ ~ ~ {CookTime: 0s} run data modify block ~ ~-1 ~ TransferCooldown set value 2

# If Data
execute if data entity @s data.Items[] \
    if entity @p[distance=..2] \
    run function data_api:command/run_command/from_array {commands: [\
        'execute if data entity @s data.Items[{Slot: 0b}].components."minecraft:custom_data".smelting_output run function data_api:block/campfires/timer {slot: "0"}', \
        'execute if data entity @s data.Items[{Slot: 1b}].components."minecraft:custom_data".smelting_output run function data_api:block/campfires/timer {slot: "1"}', \
        'execute if data entity @s data.Items[{Slot: 2b}].components."minecraft:custom_data".smelting_output run function data_api:block/campfires/timer {slot: "2"}', \
        'execute if data entity @s data.Items[{Slot: 3b}].components."minecraft:custom_data".smelting_output run function data_api:block/campfires/timer {slot: "3"}']}
execute if data entity @s data.Items[] \
    run function data_api:command/run_command/from_array {commands: [\
        'execute if data entity @s data.Items[{Slot: 0b}] unless data block ~ ~ ~ Items[{Slot: 0b}] run function data_api:block/campfires/take {slot: "0"}', \
        'execute if data entity @s data.Items[{Slot: 1b}] unless data block ~ ~ ~ Items[{Slot: 1b}] run function data_api:block/campfires/take {slot: "1"}', \
        'execute if data entity @s data.Items[{Slot: 2b}] unless data block ~ ~ ~ Items[{Slot: 2b}] run function data_api:block/campfires/take {slot: "2"}', \
        'execute if data entity @s data.Items[{Slot: 3b}] unless data block ~ ~ ~ Items[{Slot: 3b}] run function data_api:block/campfires/take {slot: "3"}']}