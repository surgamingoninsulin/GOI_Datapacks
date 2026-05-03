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
execute as @s[tag=private.data_api.check] unless predicate minecraft:flags/is_sneaking \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute as @s[tag=private.data_api.check] if data entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: 2b}] run function data_api:block/crafting_station/take {number: 2}', \
            'execute as @s[tag=private.data_api.check] if data entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: 1b}] run function data_api:block/crafting_station/take {number: 1}', \
            'execute as @s[tag=private.data_api.check] if data entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: 0b}] run function data_api:block/crafting_station/take {number: 0}']}

# Close
tag @s remove private.data_api.check
tag @e remove private.data_api.target2