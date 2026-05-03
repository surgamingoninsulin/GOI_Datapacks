#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage global:private summon.path set value "$(0):$(1)"

# List (storage)
$data modify storage global:private summon.path set from storage $(0):store entities[{id: "$(1)"}].entity
$data modify storage global:private summon.path set from storage $(0):store entities."$(1)".entity

# Prepare Data
function data_api:command/run_command/as_ternary {\
    condition: "data storage global:private summon.path.id", \
    if: ['data modify storage global:private summon.output merge from storage global:private summon.path'], \
    unless: ['data modify storage global:private summon.output.id set from storage global:private summon.path']}
data modify storage global:private summon.macro.type set from storage global:private summon.output.id

# Function
function data_api:command/macro/summon with storage global:private summon.macro

# Modify Data
execute if entity @n[tag=private.global.check_mob] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.output.type set from storage global:private summon.output.id', \
            'data modify storage global:private summon.nbt.action set from storage global:private summon.output.merge.action', \
            'data modify storage global:private summon.nbt.value set from storage global:private summon.output.merge', \
            'execute if data storage global:private summon.output.merge run function data_api:command/summon/nbt with storage global:private summon.nbt', \
            'execute if data storage global:private summon.output.model run function data_api:command/summon/model']}

# Modify Scores
execute unless entity @n[tag=private.global.check_mob] run scoreboard players set *pass private.global.summon 1

# Close
kill @e[tag=private.global.check_mob]