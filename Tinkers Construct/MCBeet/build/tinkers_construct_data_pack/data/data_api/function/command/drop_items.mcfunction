#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private drop_items.drop set from $(type) $(target) $(nbt)
$data modify storage data_api:private drop_items.nbt set value '$(nbt)'

# Clear Data
$data modify $(type) $(target) $(nbt) set value []
$function data_api:command/drop_items_player {nbt:'$(nbt)', target: "$(target)"}

# Function
execute if data storage data_api:private drop_items.drop[] run function data_api:command/drop_items_loop

# Close
data remove storage data_api:private drop_items
tag @e remove private.data_api.drop_items