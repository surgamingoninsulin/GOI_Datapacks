#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private as_ternary set value true
$execute unless $(condition) run data modify storage data_api:private as_ternary set value false

# Function
$execute if data storage data_api:private {as_ternary: true} run function data_api:command/run_command/from_array {commands: $(if)}
$execute if data storage data_api:private {as_ternary: false} run function data_api:command/run_command/from_array {commands: $(unless)}

# Close
data remove storage data_api:private as_ternary