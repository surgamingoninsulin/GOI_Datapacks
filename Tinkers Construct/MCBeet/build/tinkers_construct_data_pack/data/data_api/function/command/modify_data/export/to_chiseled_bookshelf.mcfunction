#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private export.chiseled_bookshelf.ping set value "empty"
execute unless data storage data_api:private export.from.count run data modify storage data_api:private export.from.count set value 1

# Prepare Data
$execute positioned $(chiseled_bookshelf) if data storage data_api:private export.chiseled_bookshelf{ping: "empty"} unless data block ~ ~ ~ Items[{Slot: 0b}] run data modify storage data_api:private export.chiseled_bookshelf.ping set value 0b
$execute positioned $(chiseled_bookshelf) if data storage data_api:private export.chiseled_bookshelf{ping: "empty"} unless data block ~ ~ ~ Items[{Slot: 1b}] run data modify storage data_api:private export.chiseled_bookshelf.ping set value 1b
$execute positioned $(chiseled_bookshelf) if data storage data_api:private export.chiseled_bookshelf{ping: "empty"} unless data block ~ ~ ~ Items[{Slot: 2b}] run data modify storage data_api:private export.chiseled_bookshelf.ping set value 2b
$execute positioned $(chiseled_bookshelf) if data storage data_api:private export.chiseled_bookshelf{ping: "empty"} unless data block ~ ~ ~ Items[{Slot: 3b}] run data modify storage data_api:private export.chiseled_bookshelf.ping set value 3b
$execute positioned $(chiseled_bookshelf) if data storage data_api:private export.chiseled_bookshelf{ping: "empty"} unless data block ~ ~ ~ Items[{Slot: 4b}] run data modify storage data_api:private export.chiseled_bookshelf.ping set value 4b
$execute positioned $(chiseled_bookshelf) if data storage data_api:private export.chiseled_bookshelf{ping: "empty"} unless data block ~ ~ ~ Items[{Slot: 5b}] run data modify storage data_api:private export.chiseled_bookshelf.ping set value 5b
execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} run data modify storage data_api:private export.from.Slot set from storage data_api:private export.chiseled_bookshelf.ping

# Output Data
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} run data modify block $(chiseled_bookshelf) Items append from storage data_api:private export.from

# Modify Data
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=east] run data modify storage data_api:private export.chiseled_bookshelf.facing set value "east"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=north] run data modify storage data_api:private export.chiseled_bookshelf.facing set value "north"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=south] run data modify storage data_api:private export.chiseled_bookshelf.facing set value "south"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=west] run data modify storage data_api:private export.chiseled_bookshelf.facing set value "west"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if data block ~ ~ ~ Items[{Slot: 0b}] run data modify storage data_api:private export.chiseled_bookshelf.slot0 set value "true"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if data block ~ ~ ~ Items[{Slot: 1b}] run data modify storage data_api:private export.chiseled_bookshelf.slot1 set value "true"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if data block ~ ~ ~ Items[{Slot: 2b}] run data modify storage data_api:private export.chiseled_bookshelf.slot2 set value "true"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if data block ~ ~ ~ Items[{Slot: 3b}] run data modify storage data_api:private export.chiseled_bookshelf.slot3 set value "true"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if data block ~ ~ ~ Items[{Slot: 4b}] run data modify storage data_api:private export.chiseled_bookshelf.slot4 set value "true"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) if data block ~ ~ ~ Items[{Slot: 5b}] run data modify storage data_api:private export.chiseled_bookshelf.slot5 set value "true"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) unless data block ~ ~ ~ Items[{Slot: 0b}] run data modify storage data_api:private export.chiseled_bookshelf.slot0 set value "false"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) unless data block ~ ~ ~ Items[{Slot: 1b}] run data modify storage data_api:private export.chiseled_bookshelf.slot1 set value "false"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) unless data block ~ ~ ~ Items[{Slot: 2b}] run data modify storage data_api:private export.chiseled_bookshelf.slot2 set value "false"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) unless data block ~ ~ ~ Items[{Slot: 3b}] run data modify storage data_api:private export.chiseled_bookshelf.slot3 set value "false"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) unless data block ~ ~ ~ Items[{Slot: 4b}] run data modify storage data_api:private export.chiseled_bookshelf.slot4 set value "false"
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) unless data block ~ ~ ~ Items[{Slot: 5b}] run data modify storage data_api:private export.chiseled_bookshelf.slot5 set value "false"

# Close
$execute unless data storage data_api:private export.chiseled_bookshelf{ping: "empty"} positioned $(chiseled_bookshelf) run function data_api:command/modify_data/export/to_chiseled_bookshelf_macro with storage data_api:private export.chiseled_bookshelf