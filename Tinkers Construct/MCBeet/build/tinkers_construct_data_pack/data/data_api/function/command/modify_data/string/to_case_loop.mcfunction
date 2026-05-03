#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private to_case.input[0]
data modify storage data_api:private to_case.check set from storage data_api:private to_case.input[0]

# Modify Data
$execute if data storage data_api:private to_case.keys[{values: ['$(check)']}] run data modify storage data_api:private to_case.output append from storage data_api:private to_case.keys[{values: ['$(check)']}].values[$(mode)]
$execute unless data storage data_api:private to_case.keys[{values: ['$(check)']}] run data modify storage data_api:private to_case.output append value '$(check)'

# Close
execute if data storage data_api:private to_case.input[0] run function data_api:command/modify_data/string/to_case_loop with storage data_api:private to_case