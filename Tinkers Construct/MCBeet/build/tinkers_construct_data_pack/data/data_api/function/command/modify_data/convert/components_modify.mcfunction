#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$execute if data storage data_api:private convert.components.query{mode: "function"} run function data_api:command/macro/function {function: '$(value)'}

# Dynamic
$execute if data storage data_api:private convert.components.query{mode: "dynamic"} run function data_api:command/macro/_ {command: 'data modify entity @s Item.components.$(value) set from storage data_api:private convert.components.query.input'}

# Modifier
$execute if data storage data_api:private convert.components.query{mode: "modifier"} run function data_api:command/macro/_ {command: 'item modify entity @s contents $(value)'}