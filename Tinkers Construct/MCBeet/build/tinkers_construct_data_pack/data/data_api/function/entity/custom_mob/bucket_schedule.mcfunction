#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Schedule
execute as @a \
    run function data_api:command/run_command/on_inventory {\
        command: 'execute if items entity @s contents #minecraft:fish_buckets unless data entity @s Item.components."minecraft:custom_data"{fish_bucket: true} run data modify entity @s Item.components."minecraft:custom_data".fish_bucket set value true'}