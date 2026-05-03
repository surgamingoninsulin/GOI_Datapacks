#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:protected return_number.other set value $(input)$(suffix)

# Modify Scores
execute store success storage data_api:protected return_number.bool int 1 run data modify storage data_api:protected return_number.other set from storage data_api:protected return_number.input

# Output Data
$execute if data storage data_api:protected return_number{bool: 0} run data modify storage data_api:protected return_number.output append value "$(value)"

# Close
execute if data storage data_api:protected return_number{bool: 0} run data modify storage data_api:protected return_number.pass set value false