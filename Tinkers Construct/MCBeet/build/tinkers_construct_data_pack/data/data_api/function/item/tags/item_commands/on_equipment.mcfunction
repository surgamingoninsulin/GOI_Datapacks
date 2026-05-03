#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$execute if data entity @s equipment.offhand \
    run function data_api:item/tags/item_commands/on_slot {\
        score: "-106", \
        slot: "weapon.offhand", \
        trigger: "$(trigger)"}
$execute if data entity @s equipment.head \
    run function data_api:item/tags/item_commands/on_slot {\
        score: "103", \
        slot: "armor.head", \
        trigger: "$(trigger)"}
$execute if data entity @s equipment.chest \
    run function data_api:item/tags/item_commands/on_slot {\
        score: "102", \
        slot: "armor.chest", \
        trigger: "$(trigger)"}
$execute if data entity @s equipment.legs \
    run function data_api:item/tags/item_commands/on_slot {\
        score: "101", \
        slot: "armor.legs", \
        trigger: "$(trigger)"}
$execute if data entity @s equipment.feet \
    run function data_api:item/tags/item_commands/on_slot {\
        score: "100", \
        slot: "armor.feet", \
        trigger: "$(trigger)"}