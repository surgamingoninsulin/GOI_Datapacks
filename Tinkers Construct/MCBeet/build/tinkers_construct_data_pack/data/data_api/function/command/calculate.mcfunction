#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard objectives add private.data_api.calculate dummy
$data modify storage data_api:private calculate.value set value $(args)
data modify storage data_api:private calculate.modify set value {\
    inputs: [0], \
    operation: "empty", \
    output: "feedback"}

# Prepare Inputs
execute if data storage data_api:private calculate.value.inputs{} \
    run function data_api:command/modify_data/import {\
          from: {nbt: "calculate.value.inputs", target: "data_api:private", type: "storage"}, \
          to: {nbt: "calculate.value.inputs", target: "data_api:private", type: "storage"}}

# Prepare Data
data modify storage data_api:private calculate.modify merge from storage data_api:private calculate.value
execute unless data storage data_api:private calculate.value.inputs[0] run data modify storage data_api:private calculate.merge.inputs append from storage data_api:private calculate.value.inputs
data modify storage data_api:private calculate.modify merge from storage data_api:private calculate.merge

# Validate Data
function data_api:command/calculate/inputs
function data_api:command/calculate/operation with storage data_api:private calculate.modify
data modify storage data_api:private calculate.modify.inputs set from storage data_api:private calculate.merge.list

# Calculate Value
function data_api:command/calculate/math with storage data_api:private calculate.modify

# Output Data
data modify storage data_api:private calculate.to set from storage data_api:private calculate.value.output
execute if data storage data_api:private calculate.modify{output: "feedback"} \
    run tellraw @s {\
        translate: "%s = %s", \
        with: [\
            {interpret: true, nbt: "calculate.feedback", storage: "data_api:private"}, \
            {nbt: "calculate.from", storage: "data_api:private"}]}
execute if data storage data_api:private calculate.modify.output{feedback: true} \
    run tellraw @s {\
        translate: "%s = %s", \
        with: [\
            {interpret: true, nbt: "calculate.feedback", storage: "data_api:private"}, \
            {nbt: "calculate.from", storage: "data_api:private"}]}
execute if data storage data_api:private calculate.to{} run function data_api:command/modify_data/export with storage data_api:private calculate

# Close
scoreboard objectives remove private.data_api.calculate
data remove storage data_api:private calculate