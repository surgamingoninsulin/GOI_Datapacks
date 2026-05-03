#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private rgb_to_hex.modify set value {a: 0, b: 0}

# Prepare Data
$execute store result score *valueA private.data_api.rgb_to_hex run data get storage data_api:private rgb_to_hex.input.$(channel)
$execute store result score *valueB private.data_api.rgb_to_hex run data get storage data_api:private rgb_to_hex.input.$(channel)

# Calculate Data
execute store result storage data_api:private rgb_to_hex.modify.a int 1 run scoreboard players operation *valueA private.data_api.rgb_to_hex /= *multiply private.data_api.rgb_to_hex
execute store result storage data_api:private rgb_to_hex.modify.b int 1 run scoreboard players operation *valueB private.data_api.rgb_to_hex %= *multiply private.data_api.rgb_to_hex

# Convert to base16 (valueA)
execute if data storage data_api:private rgb_to_hex.modify{a: 10} run data modify storage data_api:private rgb_to_hex.modify.a set value "A"
execute if data storage data_api:private rgb_to_hex.modify{a: 11} run data modify storage data_api:private rgb_to_hex.modify.a set value "B"
execute if data storage data_api:private rgb_to_hex.modify{a: 12} run data modify storage data_api:private rgb_to_hex.modify.a set value "C"
execute if data storage data_api:private rgb_to_hex.modify{a: 13} run data modify storage data_api:private rgb_to_hex.modify.a set value "D"
execute if data storage data_api:private rgb_to_hex.modify{a: 14} run data modify storage data_api:private rgb_to_hex.modify.a set value "E"
execute if data storage data_api:private rgb_to_hex.modify{a: 15} run data modify storage data_api:private rgb_to_hex.modify.a set value "F"
# Convert to base16 (valueB)
execute if data storage data_api:private rgb_to_hex.modify{b: 10} run data modify storage data_api:private rgb_to_hex.modify.b set value "A"
execute if data storage data_api:private rgb_to_hex.modify{b: 11} run data modify storage data_api:private rgb_to_hex.modify.b set value "B"
execute if data storage data_api:private rgb_to_hex.modify{b: 12} run data modify storage data_api:private rgb_to_hex.modify.b set value "C"
execute if data storage data_api:private rgb_to_hex.modify{b: 13} run data modify storage data_api:private rgb_to_hex.modify.b set value "D"
execute if data storage data_api:private rgb_to_hex.modify{b: 14} run data modify storage data_api:private rgb_to_hex.modify.b set value "E"
execute if data storage data_api:private rgb_to_hex.modify{b: 15} run data modify storage data_api:private rgb_to_hex.modify.b set value "F"

# Output Values
data modify storage data_api:private rgb_to_hex.output append from storage data_api:private rgb_to_hex.modify.a
data modify storage data_api:private rgb_to_hex.output append from storage data_api:private rgb_to_hex.modify.b