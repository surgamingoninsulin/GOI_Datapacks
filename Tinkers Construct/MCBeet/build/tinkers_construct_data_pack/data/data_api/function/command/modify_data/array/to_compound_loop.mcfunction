#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
$data modify storage data_api:private to_compound.output.$(start) set from storage data_api:private to_compound.input[0]

# Insert Data
execute store result storage data_api:private to_compound.start int 1 run scoreboard players add *start private.data_api.to_compound 1

# Close
data remove storage data_api:private to_compound.input[0]
execute if data storage data_api:private to_compound.input[0] run function data_api:command/modify_data/array/to_compound_loop with storage data_api:private to_compound