#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private return_data merge value {\
    pass: false, \
    type: '$(type)'}
data remove storage data_api:private return_data.values

# Prepare Data
function data_api:command/run_command/as_ternary {\
    condition: "data storage data_api:private return_data.list[0].value[0]", \
    if: ["data modify storage data_api:private return_data.values set from storage data_api:private return_data.list[0].value"], \
    unless: ["data modify storage data_api:private return_data.values append from storage data_api:private return_data.list[0].value"]}
data modify storage data_api:private return_data.check set from storage data_api:private return_data.values[0]

# If Type (data)
execute if data storage data_api:private return_data{type: "command"} run function data_api:command/modify_data/return/command with storage data_api:private return_data
execute if data storage data_api:private return_data{type: "data"} run function data_api:command/modify_data/return/data with storage data_api:private return_data
execute if data storage data_api:private return_data{type: "function"} run function data_api:command/modify_data/return/function with storage data_api:private return_data

# Modify Data
$execute if data storage data_api:private return_data{pass: true} run data modify storage data_api:private return_data.output append value "$(id)"

# Close
data remove storage data_api:private return_data.list[0]
execute if data storage data_api:private return_data.list[0] run function data_api:command/modify_data/return/main with storage data_api:private return_data.list[0]