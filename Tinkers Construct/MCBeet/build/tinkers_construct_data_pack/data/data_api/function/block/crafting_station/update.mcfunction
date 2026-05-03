#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
execute as @e[type=minecraft:marker, tag=craft.update] if data entity @s data.Items[{Slot: 0b}] at @s run data modify entity @n[type=minecraft:item_display, tag=craft.item,tag=item.0, distance=..0.4] item set from entity @s data.Items[{Slot: 0b}]
execute as @e[type=minecraft:marker, tag=craft.update] if data entity @s data.Items[{Slot: 1b}] at @s run data modify entity @n[type=minecraft:item_display, tag=craft.item,tag=item.1, distance=..0.4] item set from entity @s data.Items[{Slot: 1b}]
execute as @e[type=minecraft:marker, tag=craft.update] if data entity @s data.Items[{Slot: 2b}] at @s run data modify entity @n[type=minecraft:item_display, tag=craft.item,tag=item.2, distance=..0.4] item set from entity @s data.Items[{Slot: 2b}]

# Unless Data
execute as @e[type=minecraft:marker, tag=craft.update] unless data entity @s data.Items[{Slot: 0b}] at @s run kill @e[type=minecraft:item_display, tag=craft.item,tag=item.0, distance=..0.4]
execute as @e[type=minecraft:marker, tag=craft.update] unless data entity @s data.Items[{Slot: 1b}] at @s run kill @e[type=minecraft:item_display, tag=craft.item,tag=item.1, distance=..0.4]
execute as @e[type=minecraft:marker, tag=craft.update] unless data entity @s data.Items[{Slot: 2b}] at @s run kill @e[type=minecraft:item_display, tag=craft.item,tag=item.2, distance=..0.4]

# Close
tag @e[type=minecraft:marker, tag=craft.update] remove craft.ping
tag @e[type=minecraft:marker, tag=craft.update] remove craft.update