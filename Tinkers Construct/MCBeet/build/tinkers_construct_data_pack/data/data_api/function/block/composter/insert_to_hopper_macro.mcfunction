#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
tag @s add private.data_api.check
data modify storage data_api:private composter.item set from entity @s data.output

# Prepare Data
function data_api:block/composter/validate

# Function
function data_api:command/modify_data/export {\
    from: {\
        nbt: "composter.item", \
        target: "data_api:private", \
        type: "storage"}, \
    to: {container: "~ ~-1 ~"}}

# Modify Data
setblock ~ ~ ~ minecraft:composter[level=0]

# Close
data remove storage data_api:private composter
tag @s remove private.data_api.check