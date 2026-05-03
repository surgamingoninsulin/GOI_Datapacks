#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
summon minecraft:item ~ -100 ~ {Item: {id: "minecraft:stone"}, Tags: ["private.data_api.item"]}
data modify entity @n[type=minecraft:item, tag=private.data_api.item] Item set from entity @s SelectedItem
execute as @n[type=minecraft:item, tag=private.data_api.item] unless data entity @s Item.components."minecraft:custom_data" run function data_api:block/data
data modify storage data_api:private crafting_station.item set from entity @n[type=minecraft:item, tag=private.data_api.item] Item

# Modify Data
data modify storage data_api:private crafting_station.item.count set value 1
$data modify storage data_api:private crafting_station.item.Slot set value $(number)b
data modify entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items append from storage data_api:private crafting_station.item
item modify entity @s[gamemode=!creative] weapon.mainhand {\
    "add": true, \
    "count": -1, \
    "function": "minecraft:set_count"}

# Display
execute at @n[type=minecraft:marker, tag=private.data_api.target2] run playsound minecraft:block.wood.place block @a ~ ~ ~ 1 1.1
$execute at @n[type=minecraft:marker, tag=private.data_api.target2] \
    run summon item_display ~ ~ ~ {\
        brightness: {block: 10, sky: 10}, \
        item_display: "fixed", Rotation: [0.0f, -90.0f], \
        Tags: ["craft.item", "item.$(number)"], \
        transformation:{\
            left_rotation: [0f, 0f, 0f, 1f], \
            right_rotation: [0f, 0f, 0f, 1f], \
            translation: [0f, 0f, 0.5$(number)f], \
            scale: [0.7f, 0.7f, 0.7f]}}
$execute at @n[type=minecraft:marker, tag=private.data_api.target2] run data modify entity @n[type=minecraft:item_display, tag=craft.item,tag=item.$(number), distance=..0.4] Rotation[0] set from entity @s Rotation[0]
$execute at @n[type=minecraft:marker, tag=private.data_api.target2] \
    as @n[type=minecraft:item_display, tag=craft.item,tag=item.$(number), distance=..0.4] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/number/add {nbt: "Rotation[0]", target: "@s", type: "entity", value: 185}', \
            'function data_api:command/modify_data/number/subtract {nbt: "Rotation[0]", target: "@s", type: "entity", value: $(number)}']}
schedule function data_api:block/crafting_station/update 2t
tag @n[type=minecraft:marker, tag=private.data_api.target2] add craft.update

# Close
data remove storage data_api:private crafting_station
kill @e[type=minecraft:item, tag=private.data_api.item]
execute store result score @s adv.trigger run data get entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Triggers[0]
tag @s remove private.data_api.check