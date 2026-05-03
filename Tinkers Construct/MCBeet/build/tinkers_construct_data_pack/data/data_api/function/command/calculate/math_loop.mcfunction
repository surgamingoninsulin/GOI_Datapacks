#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private calculate.macro.value set from storage data_api:private calculate.modify.inputs[0]

# Prepare Data
data modify storage data_api:private calculate.feedback append string storage data_api:private calculate.modify.inputs[0]
$execute if data storage data_api:private calculate.modify.inputs[1] run data modify storage data_api:private calculate.feedback append from storage data_api:private calculate.operations[{values: ["$(operation)"]}].symbol

# Function
$function data_api:command/modify_data/number/$(operation) with storage data_api:private calculate.macro

# Close
data remove storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify.inputs[0] run function data_api:command/calculate/math_loop with storage data_api:private calculate.modify