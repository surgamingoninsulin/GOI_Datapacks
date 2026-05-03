#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["color"]} on vehicle \
    if data entity @s Color \
    run data modify storage data_api:private custom_entity.color set from entity @s Color
execute if data entity @s item.components."minecraft:custom_data".custom_entity_data{track: ["color"]} on vehicle \
    if data entity @s CollarColor \
    run data modify storage data_api:private custom_entity.color set from entity @s CollarColor

# If Data
execute if data storage data_api:private custom_entity \
    run function data_api:command/run_command/from_array {commands: [\
        'execute if data storage data_api:private custom_entity{color: 0b} run item modify entity @s contents data_api:function/set_color/white', \
        'execute if data storage data_api:private custom_entity{color: 1b} run item modify entity @s contents data_api:function/set_color/orange', \
        'execute if data storage data_api:private custom_entity{color: 2b} run item modify entity @s contents data_api:function/set_color/magenta', \
        'execute if data storage data_api:private custom_entity{color: 3b} run item modify entity @s contents data_api:function/set_color/light_blue', \
        'execute if data storage data_api:private custom_entity{color: 4b} run item modify entity @s contents data_api:function/set_color/yellow', \
        'execute if data storage data_api:private custom_entity{color: 5b} run item modify entity @s contents data_api:function/set_color/lime', \
        'execute if data storage data_api:private custom_entity{color: 6b} run item modify entity @s contents data_api:function/set_color/pink', \
        'execute if data storage data_api:private custom_entity{color: 7b} run item modify entity @s contents data_api:function/set_color/gray', \
        'execute if data storage data_api:private custom_entity{color: 8b} run item modify entity @s contents data_api:function/set_color/light_gray', \
        'execute if data storage data_api:private custom_entity{color: 9b} run item modify entity @s contents data_api:function/set_color/cyan', \
        'execute if data storage data_api:private custom_entity{color: 10b} run item modify entity @s contents data_api:function/set_color/purple', \
        'execute if data storage data_api:private custom_entity{color: 11b} run item modify entity @s contents data_api:function/set_color/blue', \
        'execute if data storage data_api:private custom_entity{color: 12b} run item modify entity @s contents data_api:function/set_color/brown', \
        'execute if data storage data_api:private custom_entity{color: 13b} run item modify entity @s contents data_api:function/set_color/green', \
        'execute if data storage data_api:private custom_entity{color: 14b} run item modify entity @s contents data_api:function/set_color/red', \
        'execute if data storage data_api:private custom_entity{color: 15b} run item modify entity @s contents data_api:function/set_color/black']}

# Close
data remove storage data_api:private custom_entity