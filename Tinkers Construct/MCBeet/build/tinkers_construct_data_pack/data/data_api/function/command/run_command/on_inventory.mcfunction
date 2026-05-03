#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$execute at @s run function data_api:command/run_command/on_item {\
    command: '$(command)', \
    slot: "weapon.offhand", \
    target: "@s[type=minecraft:player]", \
    type: "entity"}
$execute at @s run function data_api:command/run_command/on_item {\
    command: '$(command)', \
    slot: "armor.head", \
    target: "@s[type=minecraft:player]", \
    type: "entity"}
$execute at @s run function data_api:command/run_command/on_item {\
    command: '$(command)', \
    slot: "armor.chest", \
    target: "@s[type=minecraft:player]", \
    type: "entity"}
$execute at @s run function data_api:command/run_command/on_item {\
    command: '$(command)', \
    slot: "armor.legs", \
    target: "@s[type=minecraft:player]", \
    type: "entity"}
$execute at @s run function data_api:command/run_command/on_item {\
    command: '$(command)', \
    slot: "armor.feet", \
    target: "@s[type=minecraft:player]", \
    type: "entity"}

# Close
$execute at @s run function data_api:command/run_command/on_container {\
    command: '$(command)', \
    start: 0, \
    stop: 35, \
    target: "@s[type=minecraft:player]", \
    type: "entity"}