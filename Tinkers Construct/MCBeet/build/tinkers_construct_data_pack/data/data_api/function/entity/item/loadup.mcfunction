#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
execute as @s[type=minecraft:item, nbt={Age: 0s, Item: {id: "minecraft:bone_meal"}}] \
    unless score @s item.data_api.dropped_item matches 1.. \
    unless data entity @s Thrower run \
    function data_api:block/composter/item
execute unless score @s item.data_api.dropped_item matches 1.. \
    if data entity @s Item.components."minecraft:custom_data".temporary_data \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data remove entity @s Item.components."minecraft:custom_data"', \
            'data modify entity @s PickupDelay set value 0']}

# Close
execute if data entity @s Item.components."minecraft:custom_data".item_commands[{trigger: "dropped_item"}] run function data_api:item/tags/item_commands/on_item