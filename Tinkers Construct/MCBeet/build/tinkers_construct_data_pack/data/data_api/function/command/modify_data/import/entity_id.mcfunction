#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$scoreboard players set $(entity_id) private.data_api.import 0
scoreboard players set @n[scores={private.data_api.import=0}] private.data_api.import 1

# Prepare Data
scoreboard players set @n[type=minecraft:player, scores={private.data_api.import=1}] private.data_api.import 2
scoreboard players set @n[type=!minecraft:player, scores={private.data_api.import=1}] private.data_api.import 3
scoreboard players set @n[scores={private.data_api.import=3}, predicate=!data_api:flags/is_riding] private.data_api.import 4

# Set Mount
execute at @n[scores={private.data_api.import=4}] \
    run summon minecraft:armor_stand ~ ~ ~ {\
        Invisible: true, \
        Silent: true, \
        Small: true, \
        Tags: ["private.data_api.import_entity"]}
ride @n[scores={private.data_api.import=4}] mount @n[type=minecraft:armor_stand, tag=private.data_api.import_entity]

# Output Data
execute if entity @n[scores={private.data_api.import=2}] run data modify storage data_api:private import.from set value "minecraft:player"
execute as @n[scores={private.data_api.import=3..}] on vehicle run data modify storage data_api:private import.from set from entity @s Passengers[0].id

# Close
kill @e[type=minecraft:armor_stand, tag=private.data_api.import_entity]