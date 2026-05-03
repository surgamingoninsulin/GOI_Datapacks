#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$function data_api:command/macro/_ {command: 'execute if data storage data_api:private return_data.input$(check) run data modify storage data_api:private return_data.pass set value true'}
$function data_api:command/macro/_ {command: 'execute if data storage data_api:private return_data{input: $(check)} run data modify storage data_api:private return_data.pass set value true'}

# Modify Data
data remove storage data_api:private return_data.values[0]
data modify storage data_api:private return_data.check set from storage data_api:private return_data.values[0]

# Close
execute if data storage data_api:private return_data.values[0] \
    if data storage data_api:private return_data{pass: false} \
    run function data_api:command/modify_data/return/data with storage data_api:private return_data