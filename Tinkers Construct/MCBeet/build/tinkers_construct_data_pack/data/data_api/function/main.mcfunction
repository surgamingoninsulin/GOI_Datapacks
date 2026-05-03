#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
# Tracking: 11cpt(+2/5t + 2/20t) to 12cpt(5/5cpt + 3/20t)

# Inititalize
execute as @e[type=#data_api:initialize, tag=!init.data_api] at @s run function data_api:entity/loadup

# Block
execute if entity @n[type=marker, tag=block.data_api.glow] run function data_api:objective/set_light/check
execute if score *block_entities data_api matches 1 \
    if entity @n[type=minecraft:marker, tag=block.data_api.block_entity] \
    run function data_api:block/main

# Entity
execute if entity @n[type=#minecraft:display_entities, predicate=data_api:misc/entity/custom_mob] run function data_api:entity/custom_mob/ping

# Item
execute as @p[tag=item_commands.equipped_item, predicate=data_api:misc/item/tags/item_commands/equipped_item] run function data_api:item/tags/item_commands/on_storage_tag with entity @s {}

# Objective
scoreboard players remove @a[scores={tell.priority=1..}] tell.priority 1
scoreboard players remove @a[scores={timer.data_api.hand_cooldown=1..}] timer.data_api.hand_cooldown 1
execute as @p[scores={adv.trigger=-2147483648..}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'schedule function data_api:objective/adv_trigger 1t append', \
            'tag @s add schedule.data_api.trigger']}
execute as @p[scores={item.data_api.player_hurt=0..}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data entity @s Inventory[{}].components."minecraft:custom_data"{item_commands: [{trigger: "player_hurt"}]} run function data_api:item/tags/item_commands/on_inventory {trigger: "player_hurt"}', \
            'scoreboard players reset @s item.data_api.player_hurt']}
execute if entity @n[scores={set.light=1..15}] run function data_api:objective/set_light/ping

# Storage
execute if data storage data_api:public delay.commands[0] run function data_api:delay

# Tag
tag @n[tag=private.data_api.operator] remove private.data_api.operator