#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @e[type=#data_api:initialize] remove init.data_api
execute as @e[type=minecraft:marker, tag=block.data_api.block_entity] at @s run function data_api:block/kill
execute as @e[type=minecraft:marker, tag=private.data_api.glow] at @s run function data_api:objective/set_light/remove
execute as @e[tag=entity.data_api.custom_mob] run function data_api:entity/custom_mob/remove

# Storages
data remove storage data_api:store item_commands
data remove storage data_api:store items
function data_api:command/run_function/with_array {\
    function: "data_api:command/modify_data/trim", \
    inputs: [\
        '{nbt: [block_entities, [{pack: "mojang:minecraft"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [color_values, [{pack: "mojang:minecraft"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [components, [{pack: "genmode:data_api"}]], target: "global:store", type: "storage"}', \
        '{nbt: [data_types, [{pack: "genmode:data_api"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [entities, [{pack: "genmode:data_api"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [item_tags, [{pack: "mojang:minecraft"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [villager_level_up, [{pack: "genmode:data_api"}]], target: "data_api:store", type: "storage"}']}

# Objectives
scoreboard objectives remove adv.trigger
scoreboard objectives remove data_api
scoreboard objectives remove entity.data_api.villager_level
scoreboard objectives remove item.data_api.dropped_item
scoreboard objectives remove item.data_api.player_hurt
scoreboard objectives remove item.data_api.used_bow
scoreboard objectives remove item.data_api.used_carrot_stick
scoreboard objectives remove item.data_api.used_crossbow
scoreboard objectives remove item.data_api.used_fishing_rod
scoreboard objectives remove item.data_api.used_fungus_stick
scoreboard objectives remove item.hand_used
scoreboard objectives remove item.slot_used
scoreboard objectives remove set.light
scoreboard objectives remove tell.priority
scoreboard objectives remove timer.data_api.hand_cooldown

# Disable
datapack disable "file/data_api"
datapack disable "file/data_api (modified)"
datapack disable "file/data_api (modified).zip"
datapack disable "file/data_api.zip"
datapack disable "file/data_api-datapack"
datapack disable "file/data_api-datapack.zip"

# Close
tellraw @a {\
    color: "red", \
    fallback: "%s has been uninstalled. You may now remove the file", \
    translate: "dataPack.minecraft.uninstall", \
    with: [{fallback: "Data API", translate: "pack.data_api"}]}