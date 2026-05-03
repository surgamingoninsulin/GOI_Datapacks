#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
data modify storage data_api:private normalize_string.output append string storage data_api:private normalize_string.input[0]

# Close
data remove storage data_api:private normalize_string.input[0]
execute if data storage data_api:private normalize_string.input[0] run function data_api:command/modify_data/string/normalize_string_loop