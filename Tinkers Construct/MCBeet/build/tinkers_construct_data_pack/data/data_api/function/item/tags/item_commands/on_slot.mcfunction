#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$scoreboard players set @s item.slot_used $(score)

# Function
$function data_api:item/tags/item_commands/main {\
    slot: "$(slot)", \
    target: "@s", \
    trigger: "$(trigger)", \
    type: "entity"}

# Close
$data remove storage data_api:private on_inventory.array[{Slot: $(score)b}]