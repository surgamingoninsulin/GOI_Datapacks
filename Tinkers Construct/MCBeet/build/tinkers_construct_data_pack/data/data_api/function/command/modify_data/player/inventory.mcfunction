#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:chest_minecart ~ -100 ~ {Tags: ["private.data_api.inventory", "private.data_api.inv0"]}
summon minecraft:chest_minecart ~ -100 ~ {Tags: ["private.data_api.inventory", "private.data_api.inv1"]}

# Modify Data
data modify entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] Items set from storage data_api:private player_data.store.Inventory
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 27b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 28b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 29b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 30b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 31b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 32b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 33b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 34b}]
data modify storage data_api:private player_data.inventory append from storage data_api:private player_data.store.Inventory[{Slot: 35b}]
data modify storage data_api:private player_data.inventory[{Slot: 27b}].Slot set value 0b
data modify storage data_api:private player_data.inventory[{Slot: 28b}].Slot set value 1b
data modify storage data_api:private player_data.inventory[{Slot: 29b}].Slot set value 2b
data modify storage data_api:private player_data.inventory[{Slot: 30b}].Slot set value 3b
data modify storage data_api:private player_data.inventory[{Slot: 31b}].Slot set value 4b
data modify storage data_api:private player_data.inventory[{Slot: 32b}].Slot set value 5b
data modify storage data_api:private player_data.inventory[{Slot: 33b}].Slot set value 6b
data modify storage data_api:private player_data.inventory[{Slot: 34b}].Slot set value 7b
data modify storage data_api:private player_data.inventory[{Slot: 35b}].Slot set value 8b
data modify entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] Items set from storage data_api:private player_data.inventory

# ReturnItems
item replace entity @s container.0 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.0
item replace entity @s container.1 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.1
item replace entity @s container.2 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.2
item replace entity @s container.3 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.3
item replace entity @s container.4 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.4
item replace entity @s container.5 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.5
item replace entity @s container.6 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.6
item replace entity @s container.7 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.7
item replace entity @s container.8 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.8
item replace entity @s container.9 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.9
item replace entity @s container.10 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.10
item replace entity @s container.11 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.11
item replace entity @s container.12 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.12
item replace entity @s container.13 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.13
item replace entity @s container.14 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.14
item replace entity @s container.15 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.15
item replace entity @s container.16 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.16
item replace entity @s container.17 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.17
item replace entity @s container.18 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.18
item replace entity @s container.19 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.19
item replace entity @s container.20 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.20
item replace entity @s container.21 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.21
item replace entity @s container.22 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.22
item replace entity @s container.23 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.23
item replace entity @s container.24 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.24
item replace entity @s container.25 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.25
item replace entity @s container.26 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv0] container.26
item replace entity @s container.27 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.0
item replace entity @s container.28 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.1
item replace entity @s container.29 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.2
item replace entity @s container.30 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.3
item replace entity @s container.31 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.4
item replace entity @s container.32 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.5
item replace entity @s container.33 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.6
item replace entity @s container.34 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.7
item replace entity @s container.35 from entity @n[type=minecraft:chest_minecart, tag=private.data_api.inventory, tag=private.data_api.inv1] container.8

# Close
execute as @e[type=minecraft:chest_minecart, tag=private.data_api.inventory] run data remove entity @s Items
kill @e[type=minecraft:chest_minecart, tag=private.data_api.inventory]