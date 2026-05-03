#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$function data_api:command/macro/_ {command: 'execute if block ~ ~ ~ $(id) run data modify storage data_api:private block_entities.ping set value true'}

# Modify Data
execute if data storage data_api:private block_entities{ping: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private block_entities.summon.nbt merge from storage data_api:private block_entities.list[0]', \
            'data modify storage data_api:private block_entities.summon.nbt.data.id set from storage data_api:private block_entities.list[0].id', \
            'execute if data storage data_api:private block_entities.summon.nbt.data{crafting_station: true} run data modify storage data_api:private block_entities.summon.nbt.Tags append value "block.minecraft.crafting_station"', \
            'execute if data storage data_api:private block_entities.summon.nbt.data{id: "minecraft:chiseled_bookshelf"} run data modify storage data_api:private block_entities.summon.nbt.Tags append value "block.minecraft.chiseled_bookshelf"', \
            'execute if data storage data_api:private block_entities.summon.nbt.data{id: "minecraft:composter"} run data modify storage data_api:private block_entities.summon.nbt.Tags append value "block.minecraft.composter"', \
            'execute if data storage data_api:private block_entities.summon.nbt.data{tags: ["#minecraft:campfires"]} run data modify storage data_api:private block_entities.summon.nbt.Tags append value "block.minecraft.campfires"', \
            'execute if data storage data_api:private block_entities.summon.nbt.data{tags: ["#minecraft:furnaces"]} run data modify storage data_api:private block_entities.summon.nbt.Tags append value "block.minecraft.furnaces"', \
            'data modify storage data_api:private block_entities.summon.nbt.data.pack set from storage data_api:private block_entities.list[0].pack']}
data remove storage data_api:private block_entities.ping

# Close
data remove storage data_api:private block_entities.list[0]
execute if data storage data_api:private block_entities.list[0] run function data_api:block/block_entities/setblock_loop with storage data_api:private block_entities.list[0]