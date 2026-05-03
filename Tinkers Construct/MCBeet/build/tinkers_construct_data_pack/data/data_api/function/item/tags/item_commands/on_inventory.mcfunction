#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private on_inventory.array append from entity @s Inventory[{components: {"minecraft:custom_data": {item_commands: [{trigger: "$(trigger)"}]}}}]
$data modify storage data_api:private on_inventory.trigger set value "$(trigger)"

# Function
$execute if data entity @s SelectedItem{components: {"minecraft:custom_data": {item_commands: [{trigger: "$(trigger)"}]}}} run function data_api:item/tags/item_commands/on_mainhand with storage data_api:private on_inventory
$function data_api:item/tags/item_commands/on_equipment {trigger: "$(trigger)"}
execute if data storage data_api:private on_inventory.array[0] run function data_api:item/tags/item_commands/on_inventory_loop with storage data_api:private on_inventory.array[0]

# Close
data remove storage data_api:private on_inventory