#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private register_color_value set value {\
    value: {\
        id: "$(id)", \
        pack: "mojang:minecraft", \
        type: "$(type)"}}

# Get Color (dec)
execute at @n run summon minecraft:item_display ~ -100 ~ {\
    item: {id: "minecraft:leather_horse_armor"}, \
    Tags: ["private.data_api.color"]}
$item modify entity @n[type=minecraft:item_display, tag=private.data_api.color] contents data_api:function/set_color/$(id)
execute store result storage data_api:private register_color_value.value.dec int 1 run data get entity @n[type=minecraft:item_display, tag=private.data_api.color] item.components."minecraft:dyed_color"
kill @e[type=minecraft:item_display, tag=private.data_api.color]
function data_api:command/modify_data/number/remainder {nbt: "register_color_value.value.dec", target: "data_api:private", type: "storage", value: 16777216}

# Get Color (rgb)
data modify storage data_api:private register_color_value.value.rgb set from storage data_api:private register_color_value.value.dec
function data_api:command/modify_data/color/dec_to_rgb {\
    nbt: "register_color_value.value.rgb", \
    target: "data_api:private", \
    type: "storage"}

# Get Color (hex)
data modify storage data_api:private register_color_value.value.hex set from storage data_api:private register_color_value.value.rgb
function data_api:command/modify_data/color/rgb_to_hex {\
    nbt: "register_color_value.value.hex", \
    target: "data_api:private", \
    type: "storage"}

# Output Data
data modify storage data_api:store color_values append from storage data_api:private register_color_value.value

# Close
data remove storage data_api:private register_color_value