#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private normalize_string.input set from $(type) $(target) $(nbt)

# Return Type
data modify storage data_api:private normalize_string.return set from storage data_api:private normalize_string.input
data modify storage data_api:protected return_array.override set value false
function data_api:command/modify_data/return/return_array {nbt: "normalize_string.return", target: "data_api:private", type: "storage"}

# Function
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:private normalize_string{return: ["array"]}', \
    if: ["execute if data storage data_api:private normalize_string.input[0] run function data_api:command/modify_data/string/normalize_string_loop"], \
    unless: ["data modify storage data_api:private normalize_string.output set string storage data_api:private normalize_string.input"]}

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private normalize_string.output

# Close
data remove storage data_api:private normalize_string