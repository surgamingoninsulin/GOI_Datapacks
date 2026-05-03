#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private normalize_range.output set value {max: 2147483646, min: -2147483646}
$data modify storage data_api:private normalize_range.input set from $(type) $(target) $(nbt)

# Prepare Data (max)
data modify storage data_api:private normalize_range.output.max set from storage data_api:private normalize_range.input[1]
data modify storage data_api:private normalize_range.output.max set from storage data_api:private normalize_range.input.max
# Prepare Data (min)
data modify storage data_api:private normalize_range.output.min set from storage data_api:private normalize_range.input[0]
data modify storage data_api:private normalize_range.output.min set from storage data_api:private normalize_range.input.min

# Modify Data
execute store result storage data_api:private normalize_range.output.max int 1 run data get storage data_api:private normalize_range.output.max
execute store result storage data_api:private normalize_range.output.min int 1 run data get storage data_api:private normalize_range.output.min

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private normalize_range.output

# Close
data remove storage data_api:private normalize_range