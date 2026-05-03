#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute if data storage data_api:private calculate{loop: true} run data modify storage data_api:private calculate.from set from storage data_api:private calculate.modify.inputs[0]
data modify storage data_api:private calculate.macro set value {\
    nbt: "calculate.from", \
    target: "data_api:private", \
    type: "storage"}

# Prepare Data
execute if data storage data_api:private calculate{loop: true} run data modify storage data_api:private calculate.feedback append string storage data_api:private calculate.modify.inputs[0]
$execute if data storage data_api:private calculate{loop: true} run data modify storage data_api:private calculate.feedback append from storage data_api:private calculate.operations[{values: ["$(operation)"]}].symbol
execute if data storage data_api:private calculate{loop: true} run data remove storage data_api:private calculate.modify.inputs[0]
execute unless data storage data_api:private calculate{loop: true} if data storage data_api:private calculate.modify.inputs[1] run data modify storage data_api:private calculate.feedback append value "["

# Prepare Scores
execute if data storage data_api:private calculate.modify{operation: "range"} store result score *max private.data_api.calculate run data get storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify{operation: "range"} store result score *min private.data_api.calculate run data get storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify{operation: "mean"} store result score *total private.data_api.calculate run data get storage data_api:private calculate.modify.inputs
execute if data storage data_api:private calculate.modify{operation: "mode"} run data modify storage data_api:private calculate.mode.check set from storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify{operation: "mode"} run function data_api:command/calculate/mode_loop with storage data_api:private calculate.mode
execute if data storage data_api:private calculate.modify{operation: "mode"} store result score *max private.data_api.calculate run data get storage data_api:private calculate.mode.list[0].count

# Operations List
execute if data storage data_api:private calculate{loop: true} run function data_api:command/calculate/math_loop with storage data_api:private calculate.modify
execute if data storage data_api:private calculate.modify{operation: "square"} run function data_api:command/calculate/square
execute if data storage data_api:private calculate.modify{operation: "square_root"} run function data_api:command/calculate/square_root
execute if data storage data_api:private calculate.modify{operation: "range"} run function data_api:command/calculate/range
execute if data storage data_api:private calculate.modify{operation: "mean"} run function data_api:command/calculate/mean
execute if data storage data_api:private calculate.modify{operation: "median"} run function data_api:command/calculate/median
execute if data storage data_api:private calculate.modify{operation: "mode"} run function data_api:command/calculate/mode

# Close
execute if data storage data_api:private calculate{feedback: ["["]} run data modify storage data_api:private calculate.feedback append value "]"
execute unless data storage data_api:private calculate.from[1] run data modify storage data_api:private calculate.from set from storage data_api:private calculate.from[0]