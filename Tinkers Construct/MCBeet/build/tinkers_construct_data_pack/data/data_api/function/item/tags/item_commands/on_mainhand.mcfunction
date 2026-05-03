#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private on_inventory.macro.score set from entity @s SelectedItemSlot
data modify storage data_api:private on_inventory.macro.slot set value "weapon.mainhand"
$data modify storage data_api:private on_inventory.macro.trigger set value "$(trigger)"

# Function
function data_api:item/tags/item_commands/on_slot with storage data_api:private on_inventory.macro