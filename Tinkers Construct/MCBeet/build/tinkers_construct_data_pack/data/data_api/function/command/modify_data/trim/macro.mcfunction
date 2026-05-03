#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data remove $(type) $(target) $(nbt)$(remove)

# Modify Score
$execute store result score *count private.data_api.trim run data get $(type) $(target) $(nbt)

# Close
execute if score *count private.data_api.trim matches 1.. run data remove storage data_api:private trim.path