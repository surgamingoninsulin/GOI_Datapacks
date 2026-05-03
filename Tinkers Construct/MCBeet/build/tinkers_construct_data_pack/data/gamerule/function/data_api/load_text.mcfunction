#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$function data_api:load/gamerule {\
    default: "true", \
    function: "gamerule:data_api/load_text", \
    gamerule: "data_api/load_text", \
    name: "*load_text", \
    objective: "data_api", \
    set: "$(set)"}

# Close
data remove storage gamerule:private gamerule