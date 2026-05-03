#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard players add *round private.data_api.calculate 1

# If Scores
$execute if score *max private.data_api.calculate = *round private.data_api.calculate run data modify storage data_api:private calculate.from append from storage data_api:private calculate.modify.inputs[$(slot)]
$execute if score *min private.data_api.calculate = *round private.data_api.calculate run data modify storage data_api:private calculate.from append from storage data_api:private calculate.modify.inputs[$(slot)]

# Modify Data
$data remove storage data_api:private calculate.modify.inputs[$(slot)]
execute store result score *value private.data_api.calculate run data get storage data_api:private calculate.modify.inputs[0]
scoreboard players set *count private.data_api.calculate -1
scoreboard players set *slot private.data_api.calculate 0

# Close
execute unless score *max private.data_api.calculate <= *round private.data_api.calculate run data modify storage data_api:private calculate.median.list set from storage data_api:private calculate.modify.inputs