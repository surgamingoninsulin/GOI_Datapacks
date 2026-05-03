#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.timer dummy
execute as @s[tag=!init.data_api.custom_mob_death] run function data_api:entity/custom_mob/dead_loadup

# Modify Data
execute store result score @s private.data_api.timer run data get entity @s item.components."minecraft:custom_data".custom_entity_data.timer
execute store result entity @s item.components."minecraft:custom_data".custom_entity_data.timer int 1 run scoreboard players add @s private.data_api.timer 1
execute store result entity @s item.components."minecraft:custom_model_data".floats[0] int 1 run scoreboard players get @s private.data_api.timer

# Close
kill @s[scores={private.data_api.timer=21..}]
scoreboard objectives remove private.data_api.timer
data remove storage data_api:private converter