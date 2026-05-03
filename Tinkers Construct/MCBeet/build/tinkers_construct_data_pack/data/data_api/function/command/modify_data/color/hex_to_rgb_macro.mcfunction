#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard players reset *valueA private.data_api.hex_to_rgb
scoreboard players reset *valueB private.data_api.hex_to_rgb

# Set Score (valueA)
data remove storage data_api:private hex_to_rgb.check
data modify storage data_api:private hex_to_rgb.check set from storage data_api:private hex_to_rgb.input[0]
execute unless data storage data_api:private hex_to_rgb.check run scoreboard players set *valueA private.data_api.hex_to_rgb 0
execute if data storage data_api:private hex_to_rgb.check \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private hex_to_rgb{check: "0"} run scoreboard players set *valueA private.data_api.hex_to_rgb 0', \
            'execute if data storage data_api:private hex_to_rgb{check: "1"} run scoreboard players set *valueA private.data_api.hex_to_rgb 1', \
            'execute if data storage data_api:private hex_to_rgb{check: "2"} run scoreboard players set *valueA private.data_api.hex_to_rgb 2', \
            'execute if data storage data_api:private hex_to_rgb{check: "3"} run scoreboard players set *valueA private.data_api.hex_to_rgb 3', \
            'execute if data storage data_api:private hex_to_rgb{check: "4"} run scoreboard players set *valueA private.data_api.hex_to_rgb 4', \
            'execute if data storage data_api:private hex_to_rgb{check: "5"} run scoreboard players set *valueA private.data_api.hex_to_rgb 5', \
            'execute if data storage data_api:private hex_to_rgb{check: "6"} run scoreboard players set *valueA private.data_api.hex_to_rgb 6', \
            'execute if data storage data_api:private hex_to_rgb{check: "7"} run scoreboard players set *valueA private.data_api.hex_to_rgb 7', \
            'execute if data storage data_api:private hex_to_rgb{check: "8"} run scoreboard players set *valueA private.data_api.hex_to_rgb 8', \
            'execute if data storage data_api:private hex_to_rgb{check: "9"} run scoreboard players set *valueA private.data_api.hex_to_rgb 9', \
            'execute if data storage data_api:private hex_to_rgb{check: "A"} run scoreboard players set *valueA private.data_api.hex_to_rgb 10', \
            'execute if data storage data_api:private hex_to_rgb{check: "B"} run scoreboard players set *valueA private.data_api.hex_to_rgb 11', \
            'execute if data storage data_api:private hex_to_rgb{check: "C"} run scoreboard players set *valueA private.data_api.hex_to_rgb 12', \
            'execute if data storage data_api:private hex_to_rgb{check: "D"} run scoreboard players set *valueA private.data_api.hex_to_rgb 13', \
            'execute if data storage data_api:private hex_to_rgb{check: "E"} run scoreboard players set *valueA private.data_api.hex_to_rgb 14', \
            'execute if data storage data_api:private hex_to_rgb{check: "F"} run scoreboard players set *valueA private.data_api.hex_to_rgb 15', \
            'data remove storage data_api:private hex_to_rgb.input[0]']}

# Set Score (valueB)
data remove storage data_api:private hex_to_rgb.check
data modify storage data_api:private hex_to_rgb.check set from storage data_api:private hex_to_rgb.input[0]
execute unless data storage data_api:private hex_to_rgb.check run scoreboard players set *valueB private.data_api.hex_to_rgb 0
execute if data storage data_api:private hex_to_rgb.check \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private hex_to_rgb{check: "0"} run scoreboard players set *valueB private.data_api.hex_to_rgb 0', \
            'execute if data storage data_api:private hex_to_rgb{check: "1"} run scoreboard players set *valueB private.data_api.hex_to_rgb 1', \
            'execute if data storage data_api:private hex_to_rgb{check: "2"} run scoreboard players set *valueB private.data_api.hex_to_rgb 2', \
            'execute if data storage data_api:private hex_to_rgb{check: "3"} run scoreboard players set *valueB private.data_api.hex_to_rgb 3', \
            'execute if data storage data_api:private hex_to_rgb{check: "4"} run scoreboard players set *valueB private.data_api.hex_to_rgb 4', \
            'execute if data storage data_api:private hex_to_rgb{check: "5"} run scoreboard players set *valueB private.data_api.hex_to_rgb 5', \
            'execute if data storage data_api:private hex_to_rgb{check: "6"} run scoreboard players set *valueB private.data_api.hex_to_rgb 6', \
            'execute if data storage data_api:private hex_to_rgb{check: "7"} run scoreboard players set *valueB private.data_api.hex_to_rgb 7', \
            'execute if data storage data_api:private hex_to_rgb{check: "8"} run scoreboard players set *valueB private.data_api.hex_to_rgb 8', \
            'execute if data storage data_api:private hex_to_rgb{check: "9"} run scoreboard players set *valueB private.data_api.hex_to_rgb 9', \
            'execute if data storage data_api:private hex_to_rgb{check: "A"} run scoreboard players set *valueB private.data_api.hex_to_rgb 10', \
            'execute if data storage data_api:private hex_to_rgb{check: "B"} run scoreboard players set *valueB private.data_api.hex_to_rgb 11', \
            'execute if data storage data_api:private hex_to_rgb{check: "C"} run scoreboard players set *valueB private.data_api.hex_to_rgb 12', \
            'execute if data storage data_api:private hex_to_rgb{check: "D"} run scoreboard players set *valueB private.data_api.hex_to_rgb 13', \
            'execute if data storage data_api:private hex_to_rgb{check: "E"} run scoreboard players set *valueB private.data_api.hex_to_rgb 14', \
            'execute if data storage data_api:private hex_to_rgb{check: "F"} run scoreboard players set *valueB private.data_api.hex_to_rgb 15', \
            'data remove storage data_api:private hex_to_rgb.input[0]']}

# Calculate Scores
scoreboard players operation *valueB private.data_api.hex_to_rgb *= *multiply private.data_api.hex_to_rgb
scoreboard players operation *valueA private.data_api.hex_to_rgb += *valueB private.data_api.hex_to_rgb

# Output Data
$execute store result storage data_api:private hex_to_rgb.output.$(path) int 1 run scoreboard players get *valueA private.data_api.hex_to_rgb