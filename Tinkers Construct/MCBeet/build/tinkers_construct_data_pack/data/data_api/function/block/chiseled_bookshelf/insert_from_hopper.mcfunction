#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.item"]}
$data modify entity @n[type=minecraft:item_display, tag=private.data_api.item] item set from block $(pos) Items[{Slot: $(slot)b}]

# Prepare Data
data modify entity @n[type=minecraft:item_display, tag=private.data_api.item] item.count set value 1
execute if items entity @n[type=minecraft:item_display, tag=private.data_api.item] contents #minecraft:bookshelf_books run data modify storage data_api:private chiseled_bookshelf.pass set value true
execute if data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:custom_data"{book: true} run data modify storage data_api:private chiseled_bookshelf.pass set value true

# Revoke Data
execute if data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:custom_data"{book: false} run data modify storage data_api:private chiseled_bookshelf.pass set value false

# Output Data
execute if data storage data_api:private chiseled_bookshelf{pass: true} \
    run function data_api:command/modify_data/export {\
        from: {\
            nbt: "item", \
            target: "@n[type=minecraft:item_display, tag=private.data_api.item]", \
            type: "entity"}, \
        to: {chiseled_bookshelf: "~ ~ ~"}}
$execute if data storage data_api:private chiseled_bookshelf{pass: true} \
    run item modify block $(pos) container.$(slot) {\
    "add": true, \
    "count": -1, \
    "function": "minecraft:set_count"}
    
# Modify Data
execute if data storage data_api:private chiseled_bookshelf{pass: true} run data modify entity @s data.TransferCooldown set value 8
execute if data storage data_api:private chiseled_bookshelf{pass: true} run tag @s remove private.data_api.check

# Close
data remove storage data_api:private chiseled_bookshelf
kill @e[type=minecraft:item_display, tag=private.data_api.item]