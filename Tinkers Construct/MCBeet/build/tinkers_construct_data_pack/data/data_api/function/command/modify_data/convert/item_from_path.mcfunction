#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify entity @s item.id set value "$(0):$(1)"

# Validate
execute if data storage data_api:private convert.output.2 run tag @s add private.data_api.give_fail

# Give Command
$execute if data storage global:private give as @s[tag=!private.data_api.give_fail] run data modify storage global:private give.feedback.data.item set value "$(0):$(1)"
execute if data storage global:private give as @s[tag=private.data_api.give_fail] run data modify storage global:private give.feedback.data.item set from storage data_api:private convert.input.id

# Storage
$execute unless data entity @s item run data modify entity @s item set from storage $(0):store items[{id: "$(1)"}].item
$execute unless data entity @s item run data modify entity @s item set from storage $(0):store items."$(1)".item

# Loot Table
$execute unless data entity @s item run function data_api:command/macro/_ {command: "loot replace entity @s contents loot give:$(0)/$(1)"}
$execute unless data entity @s item run function data_api:command/macro/_ {command: "loot replace entity @s contents loot library:$(0)/item/$(1)"}
$execute unless data entity @s item run function data_api:command/macro/_ {command: "loot replace entity @s contents loot $(0):give/$(1)"}
$execute unless data entity @s item run function data_api:command/macro/_ {command: "loot replace entity @s contents loot $(0):item/debug/$(1)"}
$execute unless data entity @s item run function data_api:command/macro/_ {command: "loot replace entity @s contents loot $(0):$(1)"}

# Compatability (mc_calamity)
execute if data storage data_api:private convert.output{0: "mc_calamity"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage mc_calamity:private give.convert.path.0 set value "mc_calamity"', \
            'function mc_calamity:debug/give/get_item_from_path with storage data_api:private convert.output', \
            'data modify entity @s item set from storage mc_calamity:private give.return', \
            'data remove storage mc_calamity:private give']}

# Components
execute if data entity @s item \
    run summon minecraft:item ~ -100 ~ {\
        Item: {id: "minecraft:stone"}, \
        Tags: ["private.data_api.modify_data"]}
data modify entity @n[type=minecraft:item, tag=private.data_api.modify_data] Item set from entity @s item
execute as @n[type=minecraft:item, tag=private.data_api.modify_data] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private convert.input.components run function data_api:command/modify_data/convert/components', \
            'execute if data storage data_api:private convert.input.modifiers run function data_api:command/modify_data/convert/item_modify with storage data_api:private convert.input', \
            'execute if data storage data_api:private convert.input.modifiers[0] run function data_api:command/modify_data/convert/item_modify_loop', \
            'execute if data entity @s Item.components."minecraft:custom_data"{temporary_data: true} run data remove entity @s Item.components."minecraft:custom_data"']}

# Modify Data
data modify entity @s item.components set from entity @n[type=minecraft:item, tag=private.data_api.modify_data] Item.components
data modify storage data_api:private convert.output set from entity @s item
execute as @s[tag=private.data_api.give_fail] run data modify storage data_api:private convert.output set value {}

# Close
data remove storage data_api:private convert.output.count
data remove storage data_api:private convert.output.Slot