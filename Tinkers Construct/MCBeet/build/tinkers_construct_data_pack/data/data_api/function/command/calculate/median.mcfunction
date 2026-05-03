#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private calculate.list set from storage data_api:private calculate.modify.inputs
function data_api:command/calculate/feedback

# Prepare Scores
execute store result score *total private.data_api.calculate run data get storage data_api:private calculate.modify.inputs
execute store result score *value private.data_api.calculate run data get storage data_api:private calculate.modify.inputs[0]
scoreboard players set *count private.data_api.calculate -1
scoreboard players set *divide private.data_api.calculate 2
scoreboard players set *slot private.data_api.calculate 0

# Modify Scores
scoreboard players add *total private.data_api.calculate 1
scoreboard players operation *max private.data_api.calculate = *total private.data_api.calculate
scoreboard players operation *max private.data_api.calculate /= *divide private.data_api.calculate
scoreboard players operation *total private.data_api.calculate %= *divide private.data_api.calculate
scoreboard players operation *min private.data_api.calculate = *max private.data_api.calculate
scoreboard players operation *max private.data_api.calculate += *total private.data_api.calculate

# Function
data modify storage data_api:private calculate.median.list set from storage data_api:private calculate.modify.inputs
function data_api:command/calculate/median_loop

# Output Data
execute store result score *sum private.data_api.calculate run data get storage data_api:private calculate.from[0]
execute store result score *check private.data_api.calculate run data get storage data_api:private calculate.from[1]
scoreboard players operation *sum private.data_api.calculate += *check private.data_api.calculate
execute store result storage data_api:private calculate.from int 1 run scoreboard players operation *sum private.data_api.calculate /= *divide private.data_api.calculate