#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$function $(check)

# Modify Data
data remove storage data_api:private return_data.values[0]
data modify storage data_api:private return_data.check set from storage data_api:private return_data.values[0]

# Close
execute if data storage data_api:private return_data.values[0] \
    if data storage data_api:private return_data{pass: false} \
    run function data_api:command/modify_data/return/function with storage data_api:private return_data