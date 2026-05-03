#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private block_entities.summon set value {\
    nbt: {\
        CustomName: {translate: "?"}, \
        data: {\
            id: "data_api:unknown", \
            pack: "mojang:minecraft"}, \
        Tags: ["block.data_api.block_entity"]}, \
    position: "~ ~ ~", \
    type: "marker"}

# Prepare Data
data modify storage data_api:private block_entities.list set from storage data_api:store block_entities
execute if data storage data_api:private block_entities.list[0] run function data_api:block/block_entities/setblock_loop with storage data_api:private block_entities.list[0]

# Function
execute if block ~ ~ ~ #data_api:block_entities align xyz \
    unless entity @e[tag=data.block, dx=0,dy=0,dz=0] \
    unless entity @e[type=minecraft:marker, tag=block.data_api.block_entity, dx=0,dy=0,dz=0] \
    positioned ~0.5 ~0.5 ~0.5 \
    run function data_api:command/macro/summon with storage data_api:private block_entities.summon

# Close
data remove storage data_api:private block_entities