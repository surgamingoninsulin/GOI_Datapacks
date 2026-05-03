#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private convert.components.list set from storage global:store components
data modify storage data_api:private convert.components.value set from storage data_api:private convert.input.components

# Prepare Data
data modify storage data_api:private convert.components.default set value {\
    mode: "dynamic", \
    value: false, \
    values: false}
data modify storage data_api:private convert.components.query set from storage data_api:private convert.components.default
data modify storage data_api:private convert.components.query merge from storage data_api:private convert.components.list[0]

# Function 
data modify entity @s Item.components merge from storage data_api:private convert.input.components
function data_api:command/modify_data/convert/components_loop with storage data_api:private convert.components.query