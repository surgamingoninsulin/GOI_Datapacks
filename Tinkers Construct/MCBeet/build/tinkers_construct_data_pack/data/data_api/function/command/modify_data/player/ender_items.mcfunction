#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:chest_minecart ~ -100 ~ {Tags: ["private.data_api.ender_items"]}

# Modify Data
data modify entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] Items set from storage data_api:private player_data.store.EnderItems

# Return Items
item replace entity @s enderchest.0 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.0
item replace entity @s enderchest.1 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.1
item replace entity @s enderchest.2 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.2
item replace entity @s enderchest.3 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.3
item replace entity @s enderchest.4 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.4
item replace entity @s enderchest.5 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.5
item replace entity @s enderchest.6 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.6
item replace entity @s enderchest.7 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.7
item replace entity @s enderchest.8 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.8
item replace entity @s enderchest.9 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.9
item replace entity @s enderchest.10 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.10
item replace entity @s enderchest.11 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.11
item replace entity @s enderchest.12 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.12
item replace entity @s enderchest.13 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.13
item replace entity @s enderchest.14 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.14
item replace entity @s enderchest.15 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.15
item replace entity @s enderchest.16 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.16
item replace entity @s enderchest.17 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.17
item replace entity @s enderchest.18 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.18
item replace entity @s enderchest.19 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.19
item replace entity @s enderchest.20 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.20
item replace entity @s enderchest.21 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.21
item replace entity @s enderchest.22 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.22
item replace entity @s enderchest.23 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.23
item replace entity @s enderchest.24 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.24
item replace entity @s enderchest.25 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.25
item replace entity @s enderchest.26 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.ender_items] container.26

# Close
execute as @e[type=minecraft:chest_minecart, tag=private.data_api.ender_items] run data remove entity @s Items
kill @e[type=minecraft:chest_minecart, tag=private.data_api.ender_items]