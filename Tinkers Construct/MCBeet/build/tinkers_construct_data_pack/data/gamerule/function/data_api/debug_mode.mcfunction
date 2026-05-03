#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$function data_api:load/gamerule {\
    default: "false", \
    function: "gamerule:data_api/debug_mode", \
    gamerule: "data_api/debug_mode", \
    name: "*debug_mode", \
    objective: "data_api", \
    set: "$(set)"}

# Close
data remove storage gamerule:private gamerule