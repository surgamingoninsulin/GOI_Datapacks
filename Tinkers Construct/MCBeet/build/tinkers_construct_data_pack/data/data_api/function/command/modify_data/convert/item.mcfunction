#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute if data storage data_api:private convert{check: ["compound"]} run data modify storage data_api:private convert.output set from storage data_api:private convert.input.id
execute if data storage data_api:private convert{check: ["string"]} run data modify storage data_api:private convert.output set from storage data_api:private convert.input

# Prepare Data
function data_api:command/modify_data/string/to_array {\
    nbt: "convert.output", \
    target: "data_api:private", \
    type: "storage"}
execute if data storage data_api:private convert.output[0] run data modify storage data_api:private convert.list set from storage data_api:private convert.output
execute if data storage data_api:private convert.list[0] run data remove storage data_api:private convert.output
execute if data storage data_api:private convert.list[0] run function data_api:command/modify_data/convert/item_loop

# Set Path Variables
execute if data storage data_api:private convert.output[0] unless data storage data_api:private convert.output[1] run data modify storage data_api:private convert.output prepend value "minecraft"
function data_api:command/modify_data/array/to_compound {\
    nbt: "convert.output", \
    target: "data_api:private", \
    type: "storage"}

# Set Item
execute if data storage data_api:private convert.output.0 run summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.item"]}
execute as @n[type=minecraft:item_display, tag=private.data_api.item] run function data_api:command/modify_data/convert/item_from_path with storage data_api:private convert.output
kill @e[type=minecraft:item, tag=private.data_api.component]

# Close
execute unless data storage data_api:private convert.output.id run data modify storage data_api:private convert.output set value {}
execute as @e[type=minecraft:item_display, tag=private.data_api.item] run data remove entity @s Items
kill @e[type=minecraft:item_display, tag=private.data_api.item]