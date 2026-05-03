#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard objectives add private.data_api.campfire dummy

# Modify Scores
$execute store result score *time private.data_api.campfire run data get block ~ ~ ~ CookingTimes[$(slot)]
$execute store result score *total private.data_api.campfire run data get block ~ ~ ~ CookingTotalTimes[$(slot)]

# If Score
scoreboard players remove *total private.data_api.campfire 1
$execute if score *time private.data_api.campfire = *total private.data_api.campfire run function data_api:block/campfires/recipe_player {slot: "$(slot)"}

# Close
scoreboard objectives remove private.data_api.campfire