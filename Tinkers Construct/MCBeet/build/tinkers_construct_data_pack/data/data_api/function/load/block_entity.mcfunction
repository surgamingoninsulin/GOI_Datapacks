#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private register_block_entity set value {\
    input: {\
        CustomName: {translate: "block.minecraft.$(id)"}, \
        data: $(data), \
        id: "minecraft:$(id)", \
        pack: "mojang:minecraft"}}

# Prepare Data
execute if data storage data_api:private register_block_entity.input.data{tags: ["#minecraft:campfires"]} run data modify storage data_api:private register_block_entity.input.data.Items set value []
execute if data storage data_api:private register_block_entity.input.data{tags: ["#minecraft:furnaces"]} run data modify storage data_api:private register_block_entity.input.data.Items set value {}
execute if data storage data_api:private register_block_entity.input.data.Triggers \
    run data modify storage data_api:private register_block_entity.input.data merge value {\
        crafting_station: true, \
        Items: []}

# Output Data
data modify storage data_api:store block_entities append from storage data_api:private register_block_entity.input

# Close
data remove storage data_api:private register_block_entity