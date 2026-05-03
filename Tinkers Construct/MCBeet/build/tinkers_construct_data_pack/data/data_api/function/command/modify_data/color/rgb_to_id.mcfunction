#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.rgb_to_id dummy
$data modify storage data_api:private rgb_to_id set value {\
    output: false, \
    type: '$(pool)'}
$data modify storage data_api:private rgb_to_id.input set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private rgb_to_id.return set from storage data_api:private rgb_to_id.input
function data_api:command/modify_data/return/return_rgb {\
    nbt: "rgb_to_id.return", \
    target: "data_api:private", \
    type: "storage"}

# Prepare Data
execute if data storage data_api:private rgb_to_id{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/color/normalize_rgb {nbt: "rgb_to_id.input", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/string/to_case {case: "lower", nbt: "rgb_to_id.type", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private rgb_to_id.pool set from storage data_api:store color_values']}

# Set Aliases
execute if data storage data_api:private rgb_to_id{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private rgb_to_id{type: ""} run data modify storage data_api:private rgb_to_id.type set value "default"', \
            'execute if data storage data_api:private rgb_to_id{type: "all"} run data modify storage data_api:private rgb_to_id.type set value "default"', \
            'execute if data storage data_api:private rgb_to_id{type: "any"} run data modify storage data_api:private rgb_to_id.type set value "default"']}

# Set Scores
execute if data storage data_api:private rgb_to_id{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players set *diff private.data_api.rgb_to_id 768', \
            'scoreboard players set *multiply private.data_api.rgb_to_id -1', \
            'execute store result score *inputB private.data_api.rgb_to_id run data get storage data_api:private rgb_to_id.input.b', \
            'execute store result score *inputG private.data_api.rgb_to_id run data get storage data_api:private rgb_to_id.input.g', \
            'execute store result score *inputR private.data_api.rgb_to_id run data get storage data_api:private rgb_to_id.input.r']}

# Function
execute if data storage data_api:private rgb_to_id{return: ["rgb"]} run function data_api:command/modify_data/color/rgb_to_id_loop with storage data_api:private rgb_to_id

# Output Data
$execute unless data storage data_api:private rgb_to_id{output: false} run data modify $(type) $(target) $(nbt) set from storage data_api:private rgb_to_id.output

# Close
scoreboard objectives remove private.data_api.rgb_to_id
data remove storage data_api:private rgb_to_id