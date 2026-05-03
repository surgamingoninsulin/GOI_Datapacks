#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute unless data entity @s Item.components."minecraft:consumable".has_consume_particles run data modify entity @s Item.components."minecraft:consumable".has_consume_particles set value false

# Set Seconds
execute if data entity @s Item.components."minecraft:custom_data".item_command_data.cooldown unless data entity @s Item.components."minecraft:consumable".consume_seconds run data modify entity @s Item.components."minecraft:consumable".consume_seconds set value 0.1
execute unless data entity @s Item.components."minecraft:custom_data".item_command_data.cooldown unless data entity @s Item.components."minecraft:consumable".consume_seconds run data modify entity @s Item.components."minecraft:consumable".consume_seconds set value 1000000000

# Function
function data_api:item/tags/item_command_data/set_data {\
    component: "minecraft:consumable", \
    tag: "animation", \
    tag2: "animation", \
    value: "none"}
function data_api:item/tags/item_command_data/set_data {\
    component: "minecraft:consumable", \
    tag: "sound.sound_id", \
    tag2: "playsound", \
    value: "\"null\""}
function data_api:item/tags/item_command_data/set_data {\
    component: "minecraft:use_cooldown", \
    tag: "seconds", \
    tag2: "cooldown", \
    value: 0}

# Modify Data
data modify entity @s Item.components."minecraft:consumable".sound.sound_id set value "null"
execute unless data entity @s Item.components."minecraft:use_cooldown".cooldown_group run data modify entity @s Item.components."minecraft:use_cooldown".cooldown_group set from entity @s Item.components."minecraft:custom_data".id

# Close
data modify entity @s Item.components."minecraft:custom_data".item_command_data.checked set value true