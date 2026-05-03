#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private player_data.modify_array

# Prepare Data
$data modify storage data_api:private player_data.list0.save set from entity @s $(path)
$data modify storage data_api:private player_data.list0.store set from storage data_api:private player_data.store.$(path)
data modify storage data_api:private player_data.list1 set from storage data_api:private player_data.list0

# Function
data modify storage data_api:private player_data.modify_array.check set from storage data_api:private player_data.list0.save[0]
$data modify storage data_api:private player_data.modify_array.context set value '$(context1)'
$$(remove)

# Modify Data
data modify storage data_api:private player_data.modify_array.check set from storage data_api:private player_data.list1.store[0]
$data modify storage data_api:private player_data.modify_array.context set value '$(context0)'
$$(give)