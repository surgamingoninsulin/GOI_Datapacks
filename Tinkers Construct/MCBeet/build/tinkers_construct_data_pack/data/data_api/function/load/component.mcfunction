#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private register_component set value {\
    input: {\
        id: "data_api:$(id)", \
        mode: "dynamic", \
        pack: "genmode:data_api", \
        type: "$(type)", \
        value: '$(value)'}, \
    merge: $(merge)}

# Prepare Data
data modify storage data_api:private register_component.input merge from storage data_api:private register_component.merge

# Output Data
data modify storage global:store components append from storage data_api:private register_component.input

# Close
data remove storage data_api:private register_component