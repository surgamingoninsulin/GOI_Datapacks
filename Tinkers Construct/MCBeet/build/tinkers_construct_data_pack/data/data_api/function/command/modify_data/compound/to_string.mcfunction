#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private to_string.modify set from $(type) $(target) $(nbt)

# Return Type
execute if data storage data_api:private to_string.modify{} run data modify storage data_api:private to_string.return set value ["compound"]
execute store result storage data_api:private to_string.count int 1 run data get storage data_api:private to_string.modify

# Function
execute if data storage data_api:private to_string{return: ["compound"]} run function data_api:command/modify_data/array/to_string_macro with storage data_api:private to_string

# Output Data
$execute if data storage data_api:private to_string{return: ["compound"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private to_string.output

# Close
data remove storage data_api:private to_string