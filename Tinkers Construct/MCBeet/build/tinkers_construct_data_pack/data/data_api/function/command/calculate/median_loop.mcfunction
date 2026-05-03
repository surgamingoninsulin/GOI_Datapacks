#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score *check private.data_api.calculate run data get storage data_api:private calculate.median.list[0]
scoreboard players add *count private.data_api.calculate 1

# Modify Scores
execute if score *check private.data_api.calculate < *value private.data_api.calculate run scoreboard players operation *slot private.data_api.calculate = *count private.data_api.calculate
execute if score *check private.data_api.calculate < *value private.data_api.calculate run scoreboard players operation *value private.data_api.calculate = *check private.data_api.calculate

# Function
data remove storage data_api:private calculate.median.list[0]
execute unless data storage data_api:private calculate.median.list[0] store result storage data_api:private calculate.median.slot int 1 run scoreboard players get *slot private.data_api.calculate
execute unless data storage data_api:private calculate.median.list[0] run function data_api:command/calculate/median_macro with storage data_api:private calculate.median

# Close
execute if data storage data_api:private calculate.median.list[0] run function data_api:command/calculate/median_loop