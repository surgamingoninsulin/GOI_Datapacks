#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private item_commands.summon
data modify storage data_api:private item_commands.summon.input merge from storage data_api:private item_commands.check.summon

# Prepare Data
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:private item_commands.summon.input{}', \
    if: ["data modify storage data_api:private item_commands.summon.entity set from storage data_api:private item_commands.summon.input"], \
    unless: ["data modify storage data_api:private item_commands.summon.entity.id set from storage data_api:private item_commands.summon.input"]}

# Modify Data
execute if data storage data_api:private item_commands.summon.entity.type run data modify storage data_api:private item_commands.summon.entity.id set from storage data_api:private item_commands.summon.entity.type
execute if data storage data_api:private item_commands.check.summon{copy_motion: true} run data modify storage data_api:private item_commands.summon.entity.nbt.Motion set from entity @n[tag=private.data_api.operator] Motion
data modify storage data_api:private item_commands.summon.entity merge value {feedback: false}

# Dropped Item
execute if data storage data_api:private item_commands.check{trigger: "dropped_item"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private item_commands.summon.entity.count set from entity @s Item.count', \
            'execute as @n[tag=private.data_api.operator] at @s run function global:summon with storage data_api:private item_commands.summon', \
            'kill @s[type=item]']}
execute unless data storage data_api:private item_commands.check{trigger: "dropped_item"} run function global:summon with storage data_api:private item_commands.summon

# Close
data remove storage data_api:private item_commands.summon