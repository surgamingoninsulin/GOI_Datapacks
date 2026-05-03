#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.item"]}

# Modify Data
$item replace block ~ ~ ~ container.$(slot) with minecraft:book
$item replace entity @n[type=minecraft:item_display, tag=private.data_api.item] contents from entity @s $(hand)
data modify entity @n[type=minecraft:item_display, tag=private.data_api.item] item.count set value 1
$data modify block ~ ~ ~ Items[{Slot: $(slot)b}] merge from entity @n[type=minecraft:item_display, tag=private.data_api.item] item

# Playsound
execute if data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:enchantments" \
    run function data_api:command/run_command/from_pool {\
        commands: [\
            'playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a ~ ~ ~ 0.8 0.85', \
            'playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a ~ ~ ~ 0.8 1', \
            'playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a ~ ~ ~ 0.8 1.1']}
execute unless data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:enchantments" \
    if data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:enchantment_glint_override" \
    run function data_api:command/run_command/from_pool {\
        commands: [\
            'playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a ~ ~ ~ 0.8 0.85', \
            'playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a ~ ~ ~ 0.8 1', \
            'playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a ~ ~ ~ 0.8 1.1']}
execute unless data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:enchantments" \
    unless data entity @n[type=minecraft:item_display, tag=private.data_api.item] item.components."minecraft:enchantment_glint_override" \
    run function data_api:command/run_command/from_pool {\
        commands: [\
            'playsound minecraft:block.chiseled_bookshelf.insert block @a ~ ~ ~ 0.8 0.85', \
            'playsound minecraft:block.chiseled_bookshelf.insert block @a ~ ~ ~ 0.8 1', \
            'playsound minecraft:block.chiseled_bookshelf.insert block @a ~ ~ ~ 0.8 1.1']}

# Close
$item modify entity @s[gamemode=!creative] $(hand) {\
    "add": true, \
    "count": -1, \
    "function": "minecraft:set_count"}
kill @e[type=minecraft:item_display, tag=private.data_api.item]