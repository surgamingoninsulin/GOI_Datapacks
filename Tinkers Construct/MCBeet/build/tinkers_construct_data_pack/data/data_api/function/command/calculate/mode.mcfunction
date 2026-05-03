#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score *check private.data_api.calculate run data get storage data_api:private calculate.mode.list[0].count

# Modify Data
execute if score *check private.data_api.calculate > *max private.data_api.calculate run data remove storage data_api:private calculate.from
execute if score *check private.data_api.calculate >= *max private.data_api.calculate run data modify storage data_api:private calculate.from append from storage data_api:private calculate.mode.list[0].value

# Modify Scores
execute if score *check private.data_api.calculate > *max private.data_api.calculate run scoreboard players operation *max private.data_api.calculate = *check private.data_api.calculate

# Close
data remove storage data_api:private calculate.mode.list[0]
execute if data storage data_api:private calculate.mode.list[0] run function data_api:command/calculate/mode