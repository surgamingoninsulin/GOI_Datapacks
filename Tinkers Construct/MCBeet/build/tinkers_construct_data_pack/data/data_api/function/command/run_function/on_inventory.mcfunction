#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$execute at @s \
    run function data_api:command/run_command/on_item {\
        command: 'execute $(context) run function $(function) {number: -106, path: "equipment.offhand", slot: "weapon.offhand"}', \
        slot: "weapon.offhand", \
        target: "@s[type=minecraft:player]", \
        type: "entity"}
$execute at @s \
    run function data_api:command/run_command/on_item {\
        command: 'execute $(context) run function $(function) {number: 103, path: "equipment.head", slot: "armor.head"}', \
        slot: "armor.head", \
        target: "@s[type=minecraft:player]", \
        type: "entity"}
$execute at @s \
    run function data_api:command/run_command/on_item {\
        command: 'execute $(context) run function $(function) {number: 102, path: "equipment.chest", slot: "armor.chest"}', \
        slot: "armor.chest", \
        target: "@s[type=minecraft:player]", \
        type: "entity"}
$execute at @s \
    run function data_api:command/run_command/on_item {\
        command: 'execute $(context) run function $(function) {number: 101, path: "equipment.legs", slot: "armor.legs"}', \
        slot: "armor.legs", \
        target: "@s[type=minecraft:player]", \
        type: "entity"}
$execute at @s \
    run function data_api:command/run_command/on_item {\
        command: 'execute $(context) run function $(function) {number: 100, path: "equipment.feet", slot: "armor.feet"}', \
        slot: "armor.feet", \
        target: "@s[type=minecraft:player]", \
        type: "entity"}

# Close
$execute at @s \
    run function data_api:command/run_function/on_container {\
        context: '$(context)', \
        function: '$(function)', \
        path: "Inventory", \
        start: 0, \
        stop: 35, \
        target: "@s[type=minecraft:player]", \
        type: "entity"}