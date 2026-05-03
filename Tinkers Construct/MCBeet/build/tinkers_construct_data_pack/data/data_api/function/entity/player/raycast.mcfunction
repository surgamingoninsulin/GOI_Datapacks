#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add raycast.user
execute anchored eyes positioned ^ ^ ^ run summon minecraft:marker ~ ~ ~ {Tags: ["private.data_api.raycast"]}
data modify entity @n[type=minecraft:marker, tag=private.data_api.raycast] Rotation set from entity @s Rotation

# Set & Run Raycast
$data modify entity @n[type=minecraft:marker, tag=private.data_api.raycast] data.raycast merge value {\
    context: '$(context)', \
    command: '$(command)', \
    distance: '$(distance)', \
    entity: '$(entity)'}
$execute as @n[type=minecraft:marker, tag=private.data_api.raycast] at @s run function data_api:entity/player/raycast_$(type) with entity @s data.raycast

# Close
kill @e[tag=private.data_api.raycast]
tag @e remove ping.data_api.raycast
tag @e remove raycast.block
tag @e remove raycast.entity
tag @s remove raycast.user