#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private player_data.experience set value {\
    action: "set", \
    target: "@s", \
    type: "levels"}

# Modify Data
data modify storage data_api:private player_data.experience.amount set from storage data_api:private player_data.store.XpLevel

# Function
function data_api:command/macro/experience with storage data_api:private player_data.experience