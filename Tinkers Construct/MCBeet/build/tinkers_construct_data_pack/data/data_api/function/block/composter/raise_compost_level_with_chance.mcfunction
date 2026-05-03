#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard objectives add private.data_api.composter dummy
execute store result score *random private.data_api.composter run random value 0..100

# If Score
particle minecraft:composter ~0.5 ~0.7 ~0.5 0.2 0.2 0.2 0 5
playsound minecraft:block.composter.fill block @a ~ ~ ~ 0.3 0.8
$execute if score *random private.data_api.composter matches 1..$(chance) run function data_api:block/composter/raise_compost_level
execute if block ~ ~ ~ minecraft:composter[level=0] run function data_api:block/composter/raise_compost_level

# Close
scoreboard objectives remove private.data_api.composter