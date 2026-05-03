#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private player_data.respawn set value {dimension: "minecraft:overworld", target: "@s"}

# Modify Data (dimension)
data modify storage data_api:private player_data.respawn.dimension set from storage data_api:private player_data.store.respawn.dimension
# Modify Data (location)
data modify storage data_api:private player_data.respawn.location append from storage data_api:private player_data.store.respawn.pos[0]
data modify storage data_api:private player_data.respawn.location append value " "
data modify storage data_api:private player_data.respawn.location append from storage data_api:private player_data.store.respawn.pos[1]
data modify storage data_api:private player_data.respawn.location append value " "
data modify storage data_api:private player_data.respawn.location append from storage data_api:private player_data.store.respawn.pos[2]
data modify storage data_api:private player_data.respawn.location append value " "
data modify storage data_api:private player_data.respawn.location append from storage data_api:private player_data.store.respawn.yaw
data modify storage data_api:private player_data.respawn.location append value " "
data modify storage data_api:private player_data.respawn.location append from storage data_api:private player_data.store.respawn.pitch

# Function
function data_api:command/modify_data/array/to_string {\
    nbt: "player_data.respawn.location", \
    target: "data_api:private", \
    type: "storage"}

# Close
function data_api:command/macro/spawnpoint with storage data_api:private player_data.respawn