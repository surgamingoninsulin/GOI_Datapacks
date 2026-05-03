#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$summon minecraft:item ~ -100 ~ {\
    Item: $(output), \
    Tags: ["private.data_api.item"]}

# Prepare Data
function data_api:command/run_command/as_ternary {\
    condition: "score *count private.global.give matches 100..", \
    if: ["data modify entity @n[type=minecraft:item, tag=private.data_api.item] Item.count set value 99"], \
    unless: ["execute store result entity @n[type=minecraft:item, tag=private.data_api.item] Item.count int 1 run scoreboard players get *count private.global.give"]}
scoreboard players remove *count private.global.give 99

# Output Data
tp @n[type=minecraft:item, tag=private.data_api.item] ~ ~ ~

# Close
tag @e[type=minecraft:item, tag=private.data_api.item] remove private.data_api.item
execute if score *count private.global.give matches 1.. run function data_api:command/give with storage global:private give