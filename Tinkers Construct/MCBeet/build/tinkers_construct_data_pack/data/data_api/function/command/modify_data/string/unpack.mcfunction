#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private unpack.input set from $(type) $(target) $(nbt)

# Function
function data_api:command/modify_data/string/unpack_macro with storage data_api:private unpack

# Output Data
$execute if data storage data_api:private unpack.output run data modify $(type) $(target) $(nbt) set from storage data_api:private unpack.output

# Close
data remove storage data_api:private unpack