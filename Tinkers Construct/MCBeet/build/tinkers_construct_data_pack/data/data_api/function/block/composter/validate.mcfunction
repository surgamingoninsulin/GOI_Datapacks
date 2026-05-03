#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private composter.output set from entity @s data.output

# Prepare Data
execute if data storage data_api:private composter.output{} \
    unless data storage data_api:private composter.output.id \
    run function data_api:command/modify_data/import {\
        from: {\
            nbt: "composter.output", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {\
            nbt: "composter.output", \
            target: "data_api:private", \
            type: "storage"}}
function data_api:command/modify_data/convert {\
    nbt: "composter.output", \
    return: "item", \
    target: "data_api:private", \
    type: "storage"}

# Modify Data
data modify entity @s data.output set value {id: "minecraft:bone_meal"}
data remove storage data_api:private composter.output.count
data modify entity @s data.output merge from storage data_api:private composter.output

# Close
data remove storage data_api:private composter.output