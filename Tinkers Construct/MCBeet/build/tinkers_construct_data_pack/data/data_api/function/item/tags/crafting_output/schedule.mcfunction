#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Command
execute as @a[nbt={Inventory: [{components: {"minecraft:custom_data": {crafting_output: {}}}}]}] \
    run function data_api:command/run_function/on_inventory {\
        context: 'if data entity @s Item.count if data entity @s Item.components."minecraft:custom_data"{crafting_output: {}}', \
        function: "data_api:item/tags/crafting_output/main"}