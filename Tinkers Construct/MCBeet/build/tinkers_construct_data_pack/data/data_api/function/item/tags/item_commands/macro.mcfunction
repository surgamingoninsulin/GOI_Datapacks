#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private item_commands.macro set value $(default)
$data modify storage data_api:private item_commands.value set from storage data_api:private item_commands.check.$(name)

# Modify Data
execute if data storage data_api:private item_commands.value{} run data modify storage data_api:private item_commands.macro merge from storage data_api:private item_commands.value
$execute unless data storage data_api:private item_commands.value{} run data modify storage data_api:private item_commands.macro.$(reroute) set from storage data_api:private item_commands.value
$data modify storage data_api:private item_commands.macro merge value $(override)

# Function
$execute as @e[tag=private.data_api.operator] at @s run function $(function) with storage data_api:private item_commands.macro