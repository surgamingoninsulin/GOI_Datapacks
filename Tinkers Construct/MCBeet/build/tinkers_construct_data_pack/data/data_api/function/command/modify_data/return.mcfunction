#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.return_data dummy
$data modify storage data_api:private return_data.input set from $(type) $(target) $(nbt)

# Prepare Data
data modify storage data_api:private return_data.list set from storage data_api:store data_types

# Function
function data_api:command/modify_data/return/main with storage data_api:private return_data.list[0]

# Modify Data
execute unless data storage data_api:private return_data.output run data modify storage data_api:private return_data.output set value ["unknown"]

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private return_data.output

# Close
scoreboard objectives remove private.data_api.return_data
data remove storage data_api:private return_data