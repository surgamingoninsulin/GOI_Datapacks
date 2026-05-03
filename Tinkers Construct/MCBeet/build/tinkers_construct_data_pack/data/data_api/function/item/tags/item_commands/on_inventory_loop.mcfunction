#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private on_inventory.macro.score set value $(Slot)
$data modify storage data_api:private on_inventory.macro.slot set value "container.$(Slot)"
data modify storage data_api:private on_inventory.macro.trigger set from storage data_api:private on_inventory.trigger

# Function
function data_api:item/tags/item_commands/on_slot with storage data_api:private on_inventory.macro

# Close
execute if data storage data_api:private on_inventory.array[0] run function data_api:item/tags/item_commands/on_inventory_loop with storage data_api:private on_inventory.array[0]