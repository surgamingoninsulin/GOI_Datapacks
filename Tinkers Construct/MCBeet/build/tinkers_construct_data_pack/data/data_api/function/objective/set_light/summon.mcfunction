#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:marker ~0.5 ~0.5 ~0.5 {Tags: ["block.data_api.glow"]}

# Setblock
$execute if block ~ ~ ~ minecraft:water[level=0] run setblock ~ ~ ~ minecraft:light[level=$(level), waterlogged=true]
$execute if block ~ ~ ~ #minecraft:air run setblock ~ ~ ~ minecraft:light[level=$(level), waterlogged=false]

# Close
tag @s remove private.data_api.run