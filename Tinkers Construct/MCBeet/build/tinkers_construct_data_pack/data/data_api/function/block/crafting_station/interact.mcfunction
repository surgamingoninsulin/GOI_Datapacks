#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
tag @s add private.data_api.check
execute as @n[type=minecraft:interaction, tag=private.data_api.target] at @s \
    positioned ~ ~0.5 ~ align xyz positioned ~0.5 ~0.5 ~0.5 \
    run tag @n[type=minecraft:marker, tag=block.minecraft.crafting_station, distance=..0.4] add private.data_api.target2

# If Data
execute as @s[tag=private.data_api.check] unless predicate minecraft:flags/is_sneaking if data entity @s SelectedItem \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] unless data entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: 0b}] run function data_api:block/crafting_station/insert {number: 0}', \
            'execute as @s[tag=private.data_api.check] unless data entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: 1b}] run function data_api:block/crafting_station/insert {number: 1}', \
            'execute as @s[tag=private.data_api.check] unless data entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: 2b}] run function data_api:block/crafting_station/insert {number: 2}']}

#function data_api:block/crafting_station/insert
execute as @s[tag=private.data_api.check] if predicate minecraft:flags/is_sneaking \
    run function data_api:command/run_command/from_array {\
        commands: [\
            "schedule function data_api:block/crafting_station/update 2t", \
            "tag @n[type=minecraft:marker, tag=private.data_api.target2] add craft.ping", \
            "tag @n[type=minecraft:marker, tag=private.data_api.target2] add craft.update"]}

# Close
tag @s remove private.data_api.check
tag @e remove private.data_api.target2