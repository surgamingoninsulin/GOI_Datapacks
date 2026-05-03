#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.rgb_to_dec dummy
$data modify storage data_api:private rgb_to_dec.input set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private rgb_to_dec.return set from storage data_api:private rgb_to_dec.input
function data_api:command/modify_data/return/return_rgb {\
        nbt: "rgb_to_dec.return", \
        target: "data_api:private", \
        type: "storage"}

# Prepare Data
execute if data storage data_api:private rgb_to_dec{return: ["rgb"]} \
    run function data_api:command/modify_data/color/normalize_rgb {\
        nbt: "rgb_to_dec.input", \
        target: "data_api:private", \
        type: "storage"}

# Prepare Scores
execute if data storage data_api:private rgb_to_dec{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute store result score *blue private.data_api.rgb_to_dec run data get storage data_api:private rgb_to_dec.input.b', \
            'execute store result score *green private.data_api.rgb_to_dec run data get storage data_api:private rgb_to_dec.input.g', \
            'execute store result score *red private.data_api.rgb_to_dec run data get storage data_api:private rgb_to_dec.input.r']}

# Get Blue
# Get Green
execute if data storage data_api:private rgb_to_dec{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players set *multiply private.data_api.rgb_to_dec 256', \
            'scoreboard players operation *green private.data_api.rgb_to_dec *= *multiply private.data_api.rgb_to_dec', \
            'scoreboard players operation *blue private.data_api.rgb_to_dec += *green private.data_api.rgb_to_dec']}
# Get Red
execute if data storage data_api:private rgb_to_dec{return: ["rgb"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players set *multiply private.data_api.rgb_to_dec 65536', \
            'scoreboard players operation *red private.data_api.rgb_to_dec *= *multiply private.data_api.rgb_to_dec', \
            'scoreboard players operation *blue private.data_api.rgb_to_dec += *red private.data_api.rgb_to_dec']}

# Output Data
$execute if data storage data_api:private rgb_to_dec{return: ["rgb"]} \
    store result $(type) $(target) $(nbt) int 1 \
    run scoreboard players get *blue private.data_api.rgb_to_dec

# Close
scoreboard objectives remove private.data_api.rgb_to_dec
data remove storage data_api:private rgb_to_dec