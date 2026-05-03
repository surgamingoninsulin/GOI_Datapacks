#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @a add private.data_api.damage_sound
data modify storage data_api:private item_commands.apply_damage set value {\
    damage: {}, \
    slot: "contents", \
    target: "@s", \
    type: "entity"}

# Prepare Data
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:private item_commands.command_data.apply_damage{}', \
    if: ['data modify storage data_api:private item_commands.apply_damage.damage merge from storage data_api:private item_commands.command_data.apply_damage'], \
    unless: ['data modify storage data_api:private item_commands.apply_damage.damage.value set from storage data_api:private item_commands.command_data.apply_damage']}

# Modify Data (value)
function data_api:command/run_command/if_any {\
    commands: ["data modify storage data_api:private item_commands.apply_damage.damage.value set value 0"], \
    conditions: [\
        'if data storage data_api:private item_commands.command_data{apply_damage: false}', \
        'if data storage data_api:private item_commands.command_data{apply_damage: "false"}']}
function data_api:command/run_command/if_any {\
    commands: ["data modify storage data_api:private item_commands.apply_damage.damage.value set value 1"], \
    conditions: [\
        'if data storage data_api:private item_commands.command_data{apply_damage: true}', \
        'if data storage data_api:private item_commands.command_data{apply_damage: "true"}']}

# Function
execute unless data storage data_api:private item_commands.apply_damage{value: 0} run function data_api:command/damage_item with storage data_api:private item_commands.apply_damage