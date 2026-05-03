#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s remove init.data_api
scoreboard players add @s item.data_api.dropped_item 1

# Function
execute as @s[scores={item.data_api.dropped_item=2..}] \
    run function data_api:item/tags/item_commands/main {\
        slot: "contents", \
        target: "@s", \
        trigger: "dropped_item", \
        type: "entity"}

# Close
execute if score @s item.data_api.dropped_item matches 2.. run tag @s add init.data_api