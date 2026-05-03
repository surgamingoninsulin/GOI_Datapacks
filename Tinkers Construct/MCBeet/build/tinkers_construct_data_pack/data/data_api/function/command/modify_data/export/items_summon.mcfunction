#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute at @s \
    run summon minecraft:item ~ ~ ~ {\
        Item: {\
            id: "minecraft:stone_button", \
            components: {"minecraft:custom_data": {"data_api:export_item": true}}}, \
            Tags: ["private.data_api.item"]}

# Modify Data
data modify entity @n[type=minecraft:item, tag=private.data_api.item] Item set from storage data_api:private export.items.check
kill @e[type=minecraft:item, tag=private.data_api.item, nbt={Item: {components: {"minecraft:custom_data": {"data_api:export_item": true}}}}]

# Unless Overflow
execute unless score *count private.data_api.export > *max_stack_size private.data_api.export store result entity @n[type=minecraft:item, tag=private.data_api.item] Item.count int 1 run scoreboard players get *count private.data_api.export
execute unless score *count private.data_api.export > *max_stack_size private.data_api.export run data modify storage data_api:private export.items.value.count set value 0

# If Overflow
execute if score *count private.data_api.export > *max_stack_size private.data_api.export store result entity @n[type=minecraft:item, tag=private.data_api.item] Item.count int 1 run scoreboard players get *max_stack_size private.data_api.export
execute if score *count private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.value.count int 1 run scoreboard players operation *count private.data_api.export -= *max_stack_size private.data_api.export

# Close
tag @e remove private.data_api.item
execute unless data storage data_api:private export.items.value{count: 0} run function data_api:command/modify_data/export/items_summon