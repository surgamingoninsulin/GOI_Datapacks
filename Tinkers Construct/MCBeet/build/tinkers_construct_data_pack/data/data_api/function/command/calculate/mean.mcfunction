#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score *check private.data_api.calculate run data get storage data_api:private calculate.modify.inputs[0]

# Prepare Data
data modify storage data_api:private calculate.feedback append string storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify.inputs[1] run data modify storage data_api:private calculate.feedback append value ", "

# Modify Scores
scoreboard players operation *value private.data_api.calculate += *check private.data_api.calculate

# Output Data
execute unless data storage data_api:private calculate.modify.inputs[1] \
    store result storage data_api:private calculate.from int 1 \
    run scoreboard players operation *value private.data_api.calculate /= *total private.data_api.calculate

# Close
data remove storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify.inputs[0] run function data_api:command/calculate/mean