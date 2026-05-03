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
    function: "gamerule:data_api/block_entities", \
    gamerule: "data_api/block_entities", \
    name: "*block_entities", \
    objective: "data_api", \
    set: "$(set)"}

# Modify Data
execute if score *block_entities data_api matches 0 \
    as @e[type=marker, tag=block.data_api.block_entity] at @s \
    run function data_api:block/kill

# Close
data remove storage gamerule:private gamerule