#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute store result score @s adv.trigger run data get entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Triggers[1]
$data modify storage data_api:private crafting_station.take set from entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: $(number)b}]

# Output Item
execute if data storage data_api:private crafting_station.take.components."minecraft:custom_data"{temporary_data: true} \
    run function data_api:command/modify_data/trim {\
        nbt: ["crafting_station.take.components", "minecraft:custom_data"], \
        target: "data_api:private", \
        type: "storage"}
data remove storage data_api:private crafting_station.take.Slot
function data_api:command/modify_data/export {\
    from: {\
        nbt: "crafting_station.take", \
        target: "data_api:private", \
        type: "storage"}, \
    to: {inventory: "@s"}}

# Playsound
function data_api:command/run_command/from_pool {commands: [\
    'playsound minecraft:entity.item.pickup block @s ~ ~ ~ 0.25 1', \
    'playsound minecraft:entity.item.pickup block @s ~ ~ ~ 0.25 1.2', \
    'playsound minecraft:entity.item.pickup block @s ~ ~ ~ 0.25 1.4', \
    'playsound minecraft:entity.item.pickup block @s ~ ~ ~ 0.25 1.6', \
    'playsound minecraft:entity.item.pickup block @s ~ ~ ~ 0.25 1.8', \
    'playsound minecraft:entity.item.pickup block @s ~ ~ ~ 0.25 2']}

# Modify Display
$data remove entity @n[type=minecraft:marker, tag=private.data_api.target2] data.Items[{Slot: $(number)b}]
schedule function data_api:block/crafting_station/update 2t
tag @n[type=minecraft:marker, tag=private.data_api.target2] add craft.update

# Close
data remove storage data_api:private crafting_station
tag @s remove private.data_api.check