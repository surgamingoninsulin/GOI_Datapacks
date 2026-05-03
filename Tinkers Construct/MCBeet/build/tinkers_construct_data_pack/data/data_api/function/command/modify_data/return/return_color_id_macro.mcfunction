#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$execute if data storage data_api:store color_values[{id: "$(input)"}] run data modify storage data_api:protected return_color_id.pass set value true

# Modify Data
execute if data storage data_api:protected return_color_id{pass: true} run data modify storage data_api:protected return_color_id.output append value "color_id"

# Output Data
$execute if data storage data_api:protected return_color_id{pass: true} run data modify storage data_api:protected return_color_id.output append from storage data_api:store color_values[{id: "$(input)"}].type