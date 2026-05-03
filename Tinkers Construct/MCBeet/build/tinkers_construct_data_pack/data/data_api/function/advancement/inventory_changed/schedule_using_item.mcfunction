#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
execute as @a[tag=advancement.data_api.inv_using_item] at @s \
    run function data_api:command/run_command/on_inventory {\
        command: 'execute if data entity @s Item.components."minecraft:custom_data"{item_commands: [{trigger: "using_item"}]} \
            unless data entity @s Item.components."minecraft:custom_data".item_command_data.checked \
            run function data_api:item/tags/item_command_data/checked'}

# Close
tag @a remove advancement.data_api.inv_using_item