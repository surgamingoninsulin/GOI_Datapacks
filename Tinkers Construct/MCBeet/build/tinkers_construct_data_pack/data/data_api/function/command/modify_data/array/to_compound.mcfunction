#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.to_compound dummy
$data modify storage data_api:private to_compound.input set from $(type) $(target) $(nbt)

# Check Type
execute if data storage data_api:private to_compound{input: []} run data modify storage data_api:private to_compound.return set value ["array"]
execute if data storage data_api:private to_compound.input[0] run data modify storage data_api:private to_compound.return set value ["array"]

# Modify Data
execute if data storage data_api:private to_compound{return: ["array"]} run data modify storage data_api:private to_compound.start set value 0

# Function
execute if data storage data_api:private to_compound.start run function data_api:command/modify_data/array/to_compound_loop with storage data_api:private to_compound

# Output Data
$execute if data storage data_api:private to_compound{return: ["array"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private to_compound.output

# Close
scoreboard objectives remove private.data_api.to_compound
data remove storage data_api:private to_compound