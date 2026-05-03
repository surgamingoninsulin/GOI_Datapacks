#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$execute if data storage data_api:private player_data.list1.store[0] \
    unless data storage data_api:private player_data.list1{save: ["$(check)"]} \
    run function data_api:command/macro/_ {command: '$(context) $(check)'}

# Modify Data
data remove storage data_api:private player_data.list1.store[0]
data modify storage data_api:private player_data.modify_array.check set from storage data_api:private player_data.list1.store[0]

# Close
execute if data storage data_api:private player_data.list1.store[0] run function data_api:command/modify_data/player/modify_array_loop with storage data_api:private player_data.modify_array