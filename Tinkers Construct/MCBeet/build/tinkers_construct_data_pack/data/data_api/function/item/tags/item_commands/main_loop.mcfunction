#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s remove private.data_api.pass
data modify storage data_api:private item_commands.check set from storage data_api:private item_commands.inputs[0]

# Prepare Data
execute as @s[tag=!private.data_api.pass] \
    if data storage data_api:private item_commands.check{predicate: false} \
    run tag @s add private.data_api.pass
execute as @s[tag=!private.data_api.pass] \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:private item_commands.check.predicate", \
        if: ["function data_api:item/tags/item_commands/predicate with storage data_api:private item_commands.check"], \
        unless: ["tag @s add private.data_api.pass"]}
$execute as @s[tag=private.data_api.pass] \
    if data storage data_api:private item_commands.check.slot \
    unless data storage data_api:private item_commands.check{slot: "$(item_slot)"} \
    run tag @s remove private.data_api.pass
execute as @s[tag=private.data_api.pass] \
    if data storage data_api:private item_commands.check{on_ground: true} \
    if entity @n[nbt=!{OnGround: true}, tag=private.data_api.operator] \
    run tag @s remove private.data_api.pass

# Set Target
execute if data storage data_api:private item_commands.check{on_target: false} run data remove storage data_api:private item_commands.check.on_target
execute if data storage data_api:private item_commands.check{on_target: true} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private item_commands.check{trigger: "dropped_item"} run data modify storage data_api:private item_commands.check.on_target set value "origin"', \
            'execute if data storage data_api:private item_commands.check{trigger: "hurt_entity"} run data modify storage data_api:private item_commands.check.on_target set value "victim"']}
execute unless data storage data_api:private item_commands.check.on_target run tag @n[tag=private.data_api.user] add private.data_api.operator
execute if data storage data_api:private item_commands.check.on_target \
    unless data storage data_api:private item_commands.check{on_target: "victim"} \
    run function data_api:item/tags/item_commands/on_target with storage data_api:private item_commands.check
execute if data storage data_api:private item_commands.check{on_target: "victim"} run tag @e[tag=!private.data_api.user, nbt={HurtTime: 10s}] add private.data_api.operator 

# Modify Scores
execute as @s[tag=private.data_api.pass] run \
    function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players set *pass private.data_api.item_commands 0', \
            'execute store result score *pass private.data_api.item_commands run data get storage data_api:private item_commands.check', \
            'execute if score *pass private.data_api.item_commands matches ..2 run tag @s remove private.data_api.pass']}

# Function (commands)
execute as @s[tag=private.data_api.pass] run \
    function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private item_commands.check.run_command run function data_api:item/tags/item_commands/macro {default: {}, function: "data_api:command/macro/_", name: "run_command", reroute: "command", override: {}}', \
            'execute if data storage data_api:private item_commands.check.function run function data_api:item/tags/item_commands/macro {default: {}, function: "data_api:command/macro/function", name: "function", reroute: "function", override: {}}', \
            'execute if data storage data_api:private item_commands.check.loot run function data_api:item/tags/item_commands/macro {default: {channel: "loot", target: "~ ~ ~", type: "spawn"}, function: "data_api:command/macro/loot", name: "loot", reroute: "loot", override: {}}', \
            'execute if data storage data_api:private item_commands.check.particle run function data_api:item/tags/item_commands/macro {default: {count: 25, position: "~ ~0.5 ~", range: "0.5 1 0.5", speed: 0, target: "@a", type: "normal"}, function: "data_api:command/macro/particle", name: "particle", reroute: "particle", override: {}}', \
            'execute if data storage data_api:private item_commands.check.sound run function data_api:item/tags/item_commands/macro {default: {channel: "player", position: "~ ~ ~", volume: 1, pitch: 1, target: "@a"}, function: "data_api:command/macro/playsound", name: "sound", reroute: "sound_id", override: {}}', \
            'execute if data storage data_api:private item_commands.check.summon run function data_api:item/tags/item_commands/summon']}
# Function (data)
execute as @s[tag=private.data_api.pass] run \
    function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private item_commands.check.entity_data run function data_api:item/tags/item_commands/entity_data', \
            'execute if data storage data_api:private item_commands.check.swap run function data_api:item/tags/item_commands/swap', \
            'execute if data storage data_api:private item_commands.check.convert_item run function data_api:item/tags/item_commands/convert_item']}

# Output Data
tag @s[tag=private.data_api.pass] add private.data_api.passed

# Close
tag @e remove private.data_api.operator
data remove storage data_api:private item_commands.inputs[0]
execute if data storage data_api:private item_commands.inputs[0] \
    as @n[type=minecraft:item, tag=private.data_api.target] \
    run function data_api:item/tags/item_commands/main_loop with storage data_api:private item_commands.inputs[0]