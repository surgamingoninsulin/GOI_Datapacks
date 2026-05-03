#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard players set @s item.hand_used 1
$scoreboard players set @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {item_commands: [{trigger: "$(trigger)"}]}}}}] item.hand_used 0

# Check Hand
$execute as @s[scores={item.hand_used=0}] \
    run function data_api:item/tags/item_commands/main {\
        slot: "weapon.mainhand", \
        target: "@s", \
        trigger: "$(trigger)", \
        type: "entity"}
$execute as @s[scores={item.hand_used=1}] \
    run function data_api:item/tags/item_commands/main {\
        slot: "weapon.offhand", \
        target: "@s", \
        trigger: "$(trigger)", \
        type: "entity"}