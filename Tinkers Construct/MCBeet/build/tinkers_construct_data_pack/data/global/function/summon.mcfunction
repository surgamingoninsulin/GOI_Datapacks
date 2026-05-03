
# Initialize
$data modify storage global:private summon set value {\
    input: '$(entity)', \
    macro: {\
        nbt: {\
            DeathLootTable: "null", \
            Tags: ["private.global.check_mob"]}, \
        position: "~ -100 ~"}, \
    output: {\
        count: 1, \
        position: "~ ~ ~", \
        nbt: {}}, \
    nbt: {\
        action: "null", \
        nbt: "summon.output.nbt", \
        target: "global:private", \
        type: "storage"}, \
    value: {}}
$function data_api:command/macro/_ {command: 'data modify storage global:private summon.input set value $(entity)'}
scoreboard objectives add private.global.summon dummy
tag @s add summon.user

# Prepare Data
execute if data storage global:private summon.input.type run data modify storage global:private summon.input.id set from storage global:private summon.input.type
function data_api:command/run_command/as_ternary {\
    condition: "data storage global:private summon.input.id", \
    if: ["data modify storage global:private summon.entity set from storage global:private summon.input.id"], \
    unless: ["data modify storage global:private summon.entity set from storage global:private summon.input"]}

# Prepare Feedback
data modify storage global:private summon.feedback set value {\
    fail_count: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "parsing.int.expected", \
                with: [\
                    {interpret: true, nbt: "summon.feedback.entity", storage: "global:private"}, \
                    "minecraft:entity_type"]}, \
            {color: "gray", \
                translate: "%s %s %s %s %s%s", \
                with: [\
                    {text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private"}, \
                    {nbt: "summon.output.position", storage: "global:private"}, \
                    "{...}", \
                    {color: "red", nbt: "summon.input.count", storage: "global:private", underlined: true}, \
                    {color: "red", translate: "command.context.here"}]}]}, \
    fail_element: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "argument.resource.not_found", \
                with: [\
                    {interpret: true, nbt: "summon.feedback.entity", storage: "global:private"}, \
                    "minecraft:entity_type"]}, \
            {color: "gray", \
                translate: "%s %s%s", \
                with: [\
                    {text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private"}, \
                    {color: "red", translate: "command.context.here"}]}]}, \
    fail_element2: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "argument.resource.not_found", \
                with: [\
                    {interpret: true, nbt: "summon.feedback.entity", storage: "global:private"}, \
                    "minecraft:entity_type"]}, \
            {translate: "%s %s%s", \
                with: [\
                    {color: "gray", text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private", underlined: true}, \
                    {translate: "command.context.here"}]}]}, \
    fail_id: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "argument.id.invalid"}, \
            {translate: "%s %s", \
                with: [\
                    {color: "gray", text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private", underlined: true}, \
                    {translate: "command.context.here"}]}]}, \
    fail_nbt: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "argument.nbt.expected.compound", \
                with: [\
                    {interpret: true, nbt: "summon.feedback.entity", storage: "global:private"}, \
                    "minecraft:entity_type"]}, \
            {color: "gray", \
                translate: "%s %s %s %s%s", \
                with: [\
                    {text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private"}, \
                    {nbt: "summon.output.position", storage: "global:private"}, \
                    {color: "red", nbt: "summon.input.nbt", storage: "global:private", underlined: true}, \
                    {color: "red", translate: "command.context.here"}]}]}, \
    fail_pos: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "parsing.double.expected", \
                with: [\
                    {interpret: true, nbt: "summon.feedback.entity", storage: "global:private"}, \
                    "minecraft:entity_type"]}, \
            {color: "gray", \
                translate: "%s %s %s%s", \
                with: [\
                    {text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private"}, \
                    {color: "red", nbt: "summon.output.position", storage: "global:private", underlined: true}, \
                    {color: "red", translate: "command.context.here"}]}]}, \
    fail_quantity0: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "argument.integer.low", \
                with: [\
                    "1", \
                    {nbt: "summon.output.count", storage: "global:private"}]}, \
            {color: "gray", \
                translate: "%s %s %s %s %s%s", \
                with: [\
                    {text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private"}, \
                    {nbt: "summon.output.position", storage: "global:private"}, \
                    "{ ... }", \
                    {color: "red", nbt: "summon.input.count", storage: "global:private", underlined: true}, \
                    {color: "red", translate: "command.context.here"}]}]}, \
    fail_quantity1: {\
        color: "red", \
        translate: "%s\n%s", \
        with: [\
            {translate: "argument.integer.big", \
                with: [\
                    "640", \
                    {nbt: "summon.output.count", storage: "global:private"}]}, \
            {color: "gray", \
                translate: "%s %s %s %s %s%s", \
                with: [\
                    {text: "summon"}, \
                    {nbt: "summon.feedback.entity", storage: "global:private"}, \
                    {nbt: "summon.output.position", storage: "global:private"}, \
                    "{...}", \
                    {color: "red", nbt: "summon.input.count", storage: "global:private", underlined: true}, \
                    {color: "red", translate: "command.context.here"}]}]}, \
    success0: {\
        translate: "commands.summon.success", \
        with: [{selector: "@n[tag=private.global.target]"}]}, \
    success1: {\
        translate: "%s (%s)", \
        with: [\
            {translate: "commands.summon.success", with: [{selector: "@n[tag=private.global.target]"}]}, \
            {nbt: "summon.output.count", storage: "global:private"}]}}
data modify storage global:private summon.feedback.entity set from storage global:private summon.entity

# Verify File Path
data modify storage global:private summon.file_path set from storage global:private summon.entity
function data_api:command/verify_file_path {nbt: "summon.file_path", target: "global:private", type: "storage"}
execute if data storage global:private summon{file_path: "invalid_id"} run scoreboard players set *pass private.global.summon 0
execute if data storage global:private summon{file_path: "invalid_namespace"} run scoreboard players set *pass private.global.summon 0
execute if data storage global:private summon{file_path: "invalid_syntax"} run scoreboard players set *pass private.global.summon 1
execute if data storage global:private summon{file_path: "invalid_char"} run scoreboard players set *pass private.global.summon 2
execute if data storage global:private summon{file_path: "invalid_data_type"} run scoreboard players set *pass private.global.summon 2
execute if data storage global:private summon{file_path: "single_value"} run scoreboard players set *pass private.global.summon 3
execute if data storage global:private summon{file_path: "success"} run scoreboard players set *pass private.global.summon 4

# Split Entity Path
execute if score *pass private.global.summon matches 3..4 \
    run function data_api:command/modify_data/string/split {\
        chars: [":"], \
        nbt: "summon.entity", \
        target: "global:private", \
        type: "storage"}
execute if score *pass private.global.summon matches 3 \
    unless data storage global:private summon.entity[1] \
    run data modify storage global:private summon.entity prepend value "minecraft"

# Get Entity
execute if score *pass private.global.summon matches 3..4 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/array/to_compound {nbt: "summon.entity", target: "global:private", type: "storage"}', \
            'function data_api:command/summon/entity_from_path with storage global:private summon.entity']}

# Get Position 
execute if score *pass private.global.summon matches 3..4 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.output.position set from storage global:private summon.input.pos', \
            'data modify storage global:private summon.output.position set from storage global:private summon.input.position']}
execute if score *pass private.global.summon matches 3..4 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.return set from storage global:private summon.output.position', \
            'function data_api:command/modify_data/return/return_string {nbt: "summon.return", target: "global:private", type: "storage"}', \
            'execute if data storage global:private summon{return: ["string"]} run scoreboard players set *pass private.global.summon 7', \
            'execute if data storage global:private summon.output.position[2] run scoreboard players set *pass private.global.summon 5']}
execute if score *pass private.global.summon matches 5 unless data storage global:private summon.output.position[3] run scoreboard players set *pass private.global.summon 6
execute if score *pass private.global.summon matches 6 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.output.position insert 1 value " "', \
            'data modify storage global:private summon.output.position insert 3 value " "', \
            'function data_api:command/modify_data/array/to_string {nbt: "summon.output.position", target: "global:private", type: "storage"}', \
            'function data_api:command/summon/position with storage global:private summon.output', \
            'scoreboard players set *pass private.global.summon 7']}

# Get NBT
execute if score *pass private.global.summon matches 7 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage global:private summon.input.nbt{} run scoreboard players set *pass private.global.summon 8', \
            'execute unless data storage global:private summon.input.nbt run scoreboard players set *pass private.global.summon 9']}
execute if score *pass private.global.summon matches 8 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.nbt merge value {action: "append", value: false}', \
            'data modify storage global:private summon.nbt.value set from storage global:private summon.input.nbt', \
            'function data_api:command/summon/nbt with storage global:private summon.nbt', \
            'scoreboard players set *pass private.global.summon 9']}

# Get Count
execute if score *pass private.global.summon matches 9 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.output.count set from storage global:private summon.input.count', \
            'execute store result score *count private.global.summon run data get storage global:private summon.output.count', \
            'execute unless data storage global:private summon.input.count run scoreboard players set *pass private.global.summon 12']}
execute if score *pass private.global.summon matches 9 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.return set from storage global:private summon.output.count', \
            'function data_api:command/modify_data/return {nbt: "summon.return", target: "global:private", type: "storage"}', \
            'execute if data storage global:private summon{return: ["int"]} run scoreboard players set *pass private.global.summon 10']}
execute if score *pass private.global.summon matches 10 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if score *count private.global.summon matches 1.. run scoreboard players set *pass private.global.summon 11', \
            'execute if score *count private.global.summon matches 1..640 run scoreboard players set *pass private.global.summon 12']}

# Modify Data
execute if score *pass private.global.summon matches 12 \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.output.command set from storage global:private summon.output.run_command', \
            'data modify storage global:private summon.output.nbt.Tags append value "private.global.init"', \
            'data modify storage global:private summon.output.nbt.Tags append value "private.global.target"', \
            'data remove storage global:private summon.output.nbt.Pos']}

# Convert User
execute if score *pass private.global.summon matches 12 \
    unless data storage global:private summon.input{convert_user: true} \
    run scoreboard players set *pass private.global.summon 13
execute if score *pass private.global.summon matches 12 as @s[type=minecraft:player] run scoreboard players set *pass private.global.summon 13

# Output Entities
execute if score *pass private.global.summon matches 12 at @s run function data_api:command/summon/convert_user
execute if score *pass private.global.summon matches 13 \
    unless score *summoned private.global.summon >= *count private.global.summon \
    run function data_api:command/summon/main

# Modify Scores
execute if score *pass private.global.summon matches 13 if score *count private.global.summon matches 2.. run scoreboard players set *pass private.global.summon 14

# Send Feedback
execute as @s[type=minecraft:player] \
    unless data storage global:private summon.input{feedback: false} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if score *pass private.global.summon matches 0 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_id", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 1 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_element", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 2 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_element2", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 3..6 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_pos", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 7 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_nbt", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 8..9 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_count", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 10 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_quantity0", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 11 run tellraw @s {interpret: true, nbt: "summon.feedback.fail_quantity1", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 12..13 run tellraw @s {interpret: true, nbt: "summon.feedback.success0", storage: "global:private"}', \
            'execute if score *pass private.global.summon matches 14 run tellraw @s {interpret: true, nbt: "summon.feedback.success1", storage: "global:private"}']} 

# Close
scoreboard objectives remove private.global.summon
data remove storage global:private summon
tag @e remove private.global.target
tag @e remove summon.user
execute as @s[tag=summon.remove] run function data_api:entity/remove