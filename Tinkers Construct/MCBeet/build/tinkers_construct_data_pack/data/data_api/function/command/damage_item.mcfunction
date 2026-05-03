#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
tag @s add private.data_api.damage_sound
$data modify storage data_api:private damage_item set value {\
    add: true, \
    damage: {\
        break: true, \
        max_damage: 0, \
        value: 1}, \
    input: $(damage), \
    playsound: {\
        channel: "player", \
        pitch: "1.1", \
        position: "~ ~ ~", \
        sound_id: "minecraft:entity.item.break", \
        target: "@p[tag=private.data_api.damage_sound]", \
        volume: "0.8"}, \
    slot: "$(slot)", \
    target: "$(target)", \
    type: "$(type)"}

# Summon Entity
summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.damage_item"]}
$item replace entity @n[type=minecraft:item_display, tag=private.data_api.damage_item] contents from $(type) $(target) $(slot)

# Prepare Data (damage)
data modify storage data_api:private damage_item.damage.max_damage set from entity @n[type=minecraft:item_display, tag=private.data_api.damage_item] Item.components."minecraft:custom_data".max_damage
data modify storage data_api:private damage_item.damage.max_damage set from entity @n[type=minecraft:item_display, tag=private.data_api.damage_item] item.components."minecraft:max_damage"
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:private damage_item.input{}', \
    if: ['data modify storage data_api:private damage_item.damage merge from storage data_api:private damage_item.input'], \
    unless: ['data modify storage data_api:private damage_item.damage.value set from storage data_api:private damage_item.input']}
data modify storage data_api:private damage_item.playsound.sound_id set from entity @n[type=minecraft:item_display, tag=private.data_api.damage_item] item.components."minecraft:break_sound"

# Return Type (damage)
data modify storage data_api:private damage_item.return set from storage data_api:private damage_item.damage.value
function data_api:command/modify_data/return {\
    nbt: "damage_item.return", \
    target: "data_api:private", \
    type: "storage"}

# Modify Data
execute if data storage data_api:private damage_item{return: ["int"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/calculate {args: {inputs: [0, {nbt: "damage_item.damage.value", target: "data_api:private", type: "storage"}], operation: "subtract", output: {nbt: "damage_item.damage.value", target: "data_api:private", type: "storage"}}}', \
            'execute store result storage data_api:private damage_item.damage.value int 100000 run data get storage data_api:private damage_item.damage.value', \
            'function data_api:command/calculate {args: {inputs: [{nbt: "damage_item.damage.value", target: "data_api:private", type: "storage"}, {nbt: "damage_item.damage.max_damage", target: "data_api:private", type: "storage"}], operation: "divide", output: {nbt: "damage_item.damage.value", target: "data_api:private", type: "storage"}}}', \
            'function data_api:command/modify_data/number/subtract {nbt: "damage_item.damage.value", target: "data_api:private", type: "storage", value: 1}', \
            'execute store result storage data_api:private damage_item.value double 0.00001 run data get storage data_api:private damage_item.damage.value']}

# Function
execute if data storage data_api:private damage_item{return: ["int"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/damage_item_macro with storage data_api:private damage_item', \
            'data modify storage data_api:private damage_item merge value {slot: "contents", target: "@n[type=minecraft:item_display, tag=private.data_api.damage_item]", type: "entity"}', \
            'function data_api:command/damage_item_macro with storage data_api:private damage_item']}

# Break Item
execute if data storage data_api:private damage_item{return: ["int"]} \
    run function data_api:command/calculate {\
        args: {\
            inputs: [\
                {nbt: "damage_item.damage.max_damage", storage: "data_api:private"}, \
                {nbt: 'item.components."minecraft:damage"', entity: "@n[type=minecraft:item_display, tag=private.data_api.damage_item]"}], \
            operation: "subtract", \
            output: {nbt: "damage_item.match_damage", storage: "data_api:private"}}}

execute if data storage data_api:private damage_item{return: ["int"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private damage_item.damage{break: false} run data modify storage data_api:private damage_item.match_damage set value 1', \
            'execute if data storage data_api:private damage_item.damage{break: "force"} run data modify storage data_api:private damage_item.match_damage set value 0', \
            'function data_api:command/modify_data/integer/restrict {range: {min: 0}, nbt: "damage_item.match_damage", target: "data_api:private", type: "storage"}']}
$execute if data storage data_api:private damage_item{match_damage: 0} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'item replace $(type) $(target) $(slot) with minecraft:air', \
            'function data_api:command/macro/playsound with storage data_api:private damage_item.playsound']}

# Close
data remove storage data_api:private damage_item
kill @e[type=minecraft:item_display, tag=private.data_api.damage_item]
tag @e remove private.data_api.damage_sound