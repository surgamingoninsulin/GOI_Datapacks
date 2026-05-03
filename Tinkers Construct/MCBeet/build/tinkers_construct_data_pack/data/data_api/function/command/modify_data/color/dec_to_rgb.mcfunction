#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.dec_to_rgb dummy
$data modify storage data_api:private dec_to_rgb.input set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private dec_to_rgb.return set from storage data_api:private dec_to_rgb.input
function data_api:command/modify_data/return/return_dec {nbt: "dec_to_rgb.return", target: "data_api:private", type: "storage"}

# Prepare Data
execute if data storage data_api:private dec_to_rgb{return: ["dec"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/number/remainder {nbt: "dec_to_rgb.input", target: "data_api:private", type: "storage", value: 16777216}', \
            'scoreboard players set *multiply private.data_api.dec_to_rgb 256', \
            'scoreboard players set *multiply2 private.data_api.dec_to_rgb 65536']}

# Get Blue
execute if data storage data_api:private dec_to_rgb{return: ["dec"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute store result score *blue private.data_api.dec_to_rgb run data get storage data_api:private dec_to_rgb.input', \
            'scoreboard players operation *blue private.data_api.dec_to_rgb %= *multiply private.data_api.dec_to_rgb', \
            'execute store result storage data_api:private dec_to_rgb.output.b int 1 run scoreboard players get *blue private.data_api.dec_to_rgb']}
# Get Green
execute if data storage data_api:private dec_to_rgb{return: ["dec"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute store result score *green private.data_api.dec_to_rgb run data get storage data_api:private dec_to_rgb.input', \
            'scoreboard players operation *green private.data_api.dec_to_rgb /= *multiply private.data_api.dec_to_rgb', \
            'scoreboard players operation *green private.data_api.dec_to_rgb %= *multiply private.data_api.dec_to_rgb', \
            'execute store result storage data_api:private dec_to_rgb.output.g int 1 run scoreboard players get *green private.data_api.dec_to_rgb']}
# Get Red
execute if data storage data_api:private dec_to_rgb{return: ["dec"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute store result score *red private.data_api.dec_to_rgb run data get storage data_api:private dec_to_rgb.input', \
            'scoreboard players operation *red private.data_api.dec_to_rgb /= *multiply2 private.data_api.dec_to_rgb', \
            'execute store result storage data_api:private dec_to_rgb.output.r int 1 run scoreboard players get *red private.data_api.dec_to_rgb']}

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private dec_to_rgb.output

# Close
scoreboard objectives remove private.data_api.dec_to_rgb
data remove storage data_api:private dec_to_rgb