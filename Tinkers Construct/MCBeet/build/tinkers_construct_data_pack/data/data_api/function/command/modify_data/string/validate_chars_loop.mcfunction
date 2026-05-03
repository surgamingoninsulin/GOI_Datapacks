#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private validate_chars.input[0]
$execute unless data storage data_api:private validate_chars{list: ["$(check)"]} run data modify storage data_api:private validate_chars.pass set value false

# Modify Data
data modify storage data_api:private validate_chars.check set string storage data_api:private validate_chars.input[0]

# Close
execute if data storage data_api:private validate_chars.input[0] \
    if data storage data_api:private validate_chars{pass: true} \
    run function data_api:command/modify_data/string/validate_chars_loop with storage data_api:private validate_chars