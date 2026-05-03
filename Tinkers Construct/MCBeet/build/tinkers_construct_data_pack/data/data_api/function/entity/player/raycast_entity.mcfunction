#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute as @e[tag=!raycast.user, dx=0,dy=0,dz=0] \
    positioned ~-0.95 ~-0.95 ~-0.95 \
    run tag @s[dx=0,dy=0,dz=0] add ping.data_api.raycast

# Lock
$execute as @n[tag=ping.data_api.raycast] run tag $(entity) add raycast.entity
execute as @n[tag=raycast.entity] run tag @s add ping.data_api.raycast
tag @e remove ping.data_api.raycast

# Function 
$execute if entity @n[tag=raycast.entity] \
    as @n[tag=raycast.entity] \
    run $(command)

# Close
$execute if entity @s[distance=..$(distance)] \
    unless entity @e[tag=raycast.entity] \
    if block ~ ~ ~ $(context) positioned ^ ^ ^0.1 \
    run function data_api:entity/player/raycast_entity with entity @s data.raycast