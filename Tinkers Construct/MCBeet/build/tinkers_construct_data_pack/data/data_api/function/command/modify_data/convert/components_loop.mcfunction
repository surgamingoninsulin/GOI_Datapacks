#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private convert.components.query.input

# Prepare Data
$data modify storage data_api:private convert.components.query.check set from storage data_api:private convert.components.value.$(id)
$data modify storage data_api:private convert.components.query.input set from storage data_api:private convert.components.value.$(id)

# Get Type
function data_api:command/modify_data/return {nbt: "convert.components.query.check", target: "data_api:private", type: "storage"}
execute unless data storage data_api:private convert.components.query.type run data modify storage data_api:private convert.components.query.type set from storage data_api:private convert.components.query.check[0]

# Function
function data_api:command/modify_data/convert/components_check with storage data_api:private convert.components.query

# Modify Data
data modify storage data_api:private convert.components.query set from storage data_api:private convert.components.default
data modify storage data_api:private convert.components.query merge from storage data_api:private convert.components.list[0]

# Close
data remove storage data_api:private convert.components.list[0]
execute if data storage data_api:private convert.components.list[0] run function data_api:command/modify_data/convert/components_loop with storage data_api:private convert.components.query