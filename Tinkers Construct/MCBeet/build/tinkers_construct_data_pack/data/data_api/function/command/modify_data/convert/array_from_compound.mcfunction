#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result storage data_api:private convert.array.start int 1 run scoreboard players add *start private.data_api.convert 1

# Modify Data
$data modify storage data_api:private convert.output append from storage data_api:private convert.input.$(start)

# Clear
$execute unless data storage data_api:private convert.input.$(start) run scoreboard players operation *start private.data_api.convert = *end private.data_api.convert
$execute unless data storage data_api:private convert.input.$(start) run data remove storage data_api:private convert.output
$execute unless data storage data_api:private convert.input.$(start) run data modify storage data_api:private convert.input set from storage data_api:private convert.array.store

# Close
execute unless score *start private.data_api.convert >= *end private.data_api.convert run function data_api:command/modify_data/convert/array_from_compound with storage data_api:private convert.array