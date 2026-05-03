#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:public delay.command set from storage data_api:public delay.commands[0]

# Function
function data_api:command/macro/_ with storage data_api:public delay

# Close
data remove storage data_api:public delay.commands[0]
execute unless data storage data_api:public delay.commands[0] run data remove storage data_api:public delay