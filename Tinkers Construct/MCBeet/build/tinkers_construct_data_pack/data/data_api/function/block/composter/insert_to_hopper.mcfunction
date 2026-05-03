#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute as @s if block ~ ~-1 ~ minecraft:hopper[enabled=true] run tag @s add private.data_api.check

# Modify Data
execute as @s[tag=private.data_api.check] \
    if data block ~ ~-1 ~ Items[{id: "minecraft:bone_meal", Slot: 0b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'item modify block ~ ~-1 ~ container.0 {"add": true, "count": -1, "function": "minecraft:set_count"}', \
            'tag @s remove private.data_api.check']}
execute as @s[tag=private.data_api.check] \
    if data block ~ ~-1 ~ Items[{id: "minecraft:bone_meal", Slot: 1b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'item modify block ~ ~-1 ~ container.1 {"add": true, "count": -1, "function": "minecraft:set_count"}', \
            'tag @s remove private.data_api.check']}
execute as @s[tag=private.data_api.check] \
    if data block ~ ~-1 ~ Items[{id: "minecraft:bone_meal", Slot: 2b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'item modify block ~ ~-1 ~ container.2 {"add": true, "count": -1, "function": "minecraft:set_count"}', \
            'tag @s remove private.data_api.check']}
execute as @s[tag=private.data_api.check] \
    if data block ~ ~-1 ~ Items[{id: "minecraft:bone_meal", Slot: 3b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'item modify block ~ ~-1 ~ container.3 {"add": true, "count": -1, "function": "minecraft:set_count"}', \
            'tag @s remove private.data_api.check']}
execute as @s[tag=private.data_api.check] \
    if data block ~ ~-1 ~ Items[{id: "minecraft:bone_meal", Slot: 4b}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'item modify block ~ ~-1 ~ container.4 {"add": true, "count": -1, "function": "minecraft:set_count"}', \
            'tag @s remove private.data_api.check']}

# Function
execute as @s[tag=!private.data_api.check] if block ~ ~-1 ~ minecraft:hopper[enabled=true] run function data_api:block/composter/insert_to_hopper_macro

# Close
tag @s remove ping.data_api.composter_full
tag @s remove private.data_api.check
tag @s remove private.data_api.stall