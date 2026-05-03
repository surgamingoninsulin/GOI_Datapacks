#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard players reset *list private.data_api.calculate
execute store result score *check private.data_api.calculate run data get storage data_api:private calculate.modify.inputs[0]

# Prepare Data
data modify storage data_api:private calculate.mode.query set value {count: 0}
$data modify storage data_api:private calculate.mode.query merge from storage data_api:private calculate.mode.list[{value: $(check)}]
data modify storage data_api:private calculate.feedback append string storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify.inputs[1] run data modify storage data_api:private calculate.feedback append value ", "

# Modify Data
execute if data storage data_api:private calculate.mode.query.value \
    store result score *list private.data_api.calculate \
    run data get storage data_api:private calculate.mode.query.count
$execute unless data storage data_api:private calculate.mode.query.value run data modify storage data_api:private calculate.mode.query.value set value $(check)

# Output Data
execute store result storage data_api:private calculate.mode.query.count int 1 run scoreboard players add *list private.data_api.calculate 1
$data modify storage data_api:private calculate.mode.list[{value: $(check)}] set from storage data_api:private calculate.mode.query
$execute unless data storage data_api:private calculate.mode.list[{value: $(check)}] run data modify storage data_api:private calculate.mode.list append from storage data_api:private calculate.mode.query

# Close
data remove storage data_api:private calculate.modify.inputs[0]
data modify storage data_api:private calculate.mode.check set from storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify.inputs[0] run function data_api:command/calculate/mode_loop with storage data_api:private calculate.mode