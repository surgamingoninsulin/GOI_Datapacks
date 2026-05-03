#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private player_data.teleport.target set value "@s"

# Modify Data
data modify storage data_api:private player_data.teleport.location append from storage data_api:private player_data.store.Pos[0]
data modify storage data_api:private player_data.teleport.location append value " "
data modify storage data_api:private player_data.teleport.location append from storage data_api:private player_data.store.Pos[1]
data modify storage data_api:private player_data.teleport.location append value " "
data modify storage data_api:private player_data.teleport.location append from storage data_api:private player_data.store.Pos[2]

# Function
function data_api:command/modify_data/array/to_string {\
    nbt: "player_data.teleport.location", \
    target: "data_api:private", \
    type: "storage"}

# Close
function data_api:command/macro/teleport with storage data_api:private player_data.teleport