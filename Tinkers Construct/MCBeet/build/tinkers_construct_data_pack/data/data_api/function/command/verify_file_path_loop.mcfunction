#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data remove storage data_api:private file_path.chars[0]

# Modify Score
$execute unless data storage data_api:private file_path{char_list: ["$(check)"]} run data modify storage data_api:private file_path.output set value "invalid_char"

# Modify Data
data modify storage data_api:private file_path.check set from storage data_api:private file_path.chars[0]

# Close
execute if data storage data_api:private file_path{output: "success"} \
    if data storage data_api:private file_path.chars[0] \
    run function data_api:command/verify_file_path_loop with storage data_api:private file_path