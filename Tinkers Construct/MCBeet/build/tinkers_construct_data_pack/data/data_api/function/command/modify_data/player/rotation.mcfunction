#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private player_data.rotate.target set value "@s"

# Modify Data
data modify storage data_api:private player_data.rotate.location append from storage data_api:private player_data.store.Rotation[0]
data modify storage data_api:private player_data.rotate.location append value " "
data modify storage data_api:private player_data.rotate.location append from storage data_api:private player_data.store.Rotation[1]

# Function
function data_api:command/modify_data/array/to_string {nbt: "player_data.rotate.location", target: "data_api:private", type: "storage"}

# Close
function data_api:command/macro/rotate with storage data_api:private player_data.rotate