#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private rgb_to_id.value set from storage data_api:private rgb_to_id.pool[0]

# Prepare Scores
execute store result score *valueB private.data_api.rgb_to_id run data get storage data_api:private rgb_to_id.value.rgb.b
execute store result score *valueG private.data_api.rgb_to_id run data get storage data_api:private rgb_to_id.value.rgb.g
execute store result score *valueR private.data_api.rgb_to_id run data get storage data_api:private rgb_to_id.value.rgb.r

# Calculate Values
scoreboard players operation *valueB private.data_api.rgb_to_id -= *inputB private.data_api.rgb_to_id
scoreboard players operation *valueG private.data_api.rgb_to_id -= *inputG private.data_api.rgb_to_id
scoreboard players operation *valueR private.data_api.rgb_to_id -= *inputR private.data_api.rgb_to_id

# Absolute Value
execute if score *valueR private.data_api.rgb_to_id matches ..-1 run scoreboard players operation *valueR private.data_api.rgb_to_id *= *multiply private.data_api.rgb_to_id
execute if score *valueG private.data_api.rgb_to_id matches ..-1 run scoreboard players operation *valueG private.data_api.rgb_to_id *= *multiply private.data_api.rgb_to_id
execute if score *valueB private.data_api.rgb_to_id matches ..-1 run scoreboard players operation *valueB private.data_api.rgb_to_id *= *multiply private.data_api.rgb_to_id

# Calculate Diff
scoreboard players operation *valueR private.data_api.rgb_to_id += *valueG private.data_api.rgb_to_id
scoreboard players operation *valueR private.data_api.rgb_to_id += *valueB private.data_api.rgb_to_id

# Compare Values
$execute if score *valueR private.data_api.rgb_to_id < *diff private.data_api.rgb_to_id \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private rgb_to_id{type: "default"}', \
        if: [\
            'data modify storage data_api:private rgb_to_id.output set from storage data_api:private rgb_to_id.pool[0].id', \
            'scoreboard players operation *diff private.data_api.rgb_to_id = *valueR private.data_api.rgb_to_id'], \
        unless: [\
            'execute if data storage data_api:private rgb_to_id.value{type: "$(type)"} run data modify storage data_api:private rgb_to_id.output set from storage data_api:private rgb_to_id.pool[0].id', \
            'execute if data storage data_api:private rgb_to_id.value{type: "$(type)"} run scoreboard players operation *diff private.data_api.rgb_to_id = *valueR private.data_api.rgb_to_id']}

# Close
data remove storage data_api:private rgb_to_id.pool[0]
execute if data storage data_api:private rgb_to_id.pool[0] \
    unless score *diff private.data_api.rgb_to_id matches 0 \
    run function data_api:command/modify_data/color/rgb_to_id_loop with storage data_api:private rgb_to_id