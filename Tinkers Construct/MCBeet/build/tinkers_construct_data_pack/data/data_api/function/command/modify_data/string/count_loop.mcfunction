#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
data remove storage data_api:private count_chars.input[0]

# Modify Scores
$execute if data storage data_api:private count_chars{list: ["$(check)"]} run scoreboard players add *count private.data_api.count 1

# Modify Data
data modify storage data_api:private count_chars.check set from storage data_api:private count_chars.input[0]

# Close
execute if data storage data_api:private count_chars.input[0] run function data_api:command/modify_data/string/count_loop with storage data_api:private count_chars