#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute align xyz run tag @n[tag=data.block, dx=0,dy=0,dz=0] add raycast.block

# Lock
execute if entity @n[tag=raycast.block] run tag @s add ping.data_api.raycast
$execute unless block ~ ~ ~ $(context) run tag @s add ping.data_api.raycast

# Function 
$execute unless entity @n[tag=raycast.block] \
    unless block ~ ~ ~ $(context) \
    as @n[tag=raycast.user] \
    run $(command)
$execute if entity @n[tag=raycast.block] \
    as @n[tag=raycast.user] \
    run $(command)

# Close
$execute if entity @s[distance=..$(distance)] \
    unless entity @s[tag=ping.data_api.raycast] \
    if block ~ ~ ~ $(context) \
    positioned ^ ^ ^0.1 run \
    function data_api:entity/player/raycast_block with entity @s data.raycast