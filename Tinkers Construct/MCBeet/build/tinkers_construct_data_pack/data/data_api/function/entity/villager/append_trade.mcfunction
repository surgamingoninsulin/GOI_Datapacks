#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private append_trade.value set value $(trade)
data modify storage data_api:private append_trade.modify set from storage data_api:private append_trade.value
$data modify storage data_api:private append_trade.villager set value '$(villager)'

# Prepare Data
function data_api:command/run_command/from_array {\
    commands: [\
        'data modify storage data_api:private append_trade.merge.buy set from storage data_api:private append_trade.value.buy[0]', \
        'data modify storage data_api:private append_trade.merge.buyB set from storage data_api:private append_trade.value.buy[1]']}
function data_api:command/run_command/from_array {\
    commands: [\
        'execute unless data storage data_api:private append_trade.merge.buy run data modify storage data_api:private append_trade.merge.buy set from storage data_api:private append_trade.value.buy', \
        'execute unless data storage data_api:private append_trade.merge.buyB run data modify storage data_api:private append_trade.merge.buyB set from storage data_api:private append_trade.value.buyB', \
        'execute unless data storage data_api:private append_trade.merge.sell run data modify storage data_api:private append_trade.merge.sell set from storage data_api:private append_trade.value.sell']}
function data_api:command/run_command/from_array {\
    commands: [\
        'function data_api:command/modify_data/import {from: {nbt: "append_trade.merge.buy", target: "data_api:private", type: "storage"}, to: {nbt: "append_trade.merge.buy", target: "data_api:private", type: "storage"}}', \
        'function data_api:command/modify_data/import {from: {nbt: "append_trade.merge.buyB", target: "data_api:private", type: "storage"}, to: {nbt: "append_trade.merge.buyB", target: "data_api:private", type: "storage"}}', \
        'function data_api:command/modify_data/import {from: {nbt: "append_trade.merge.sell", target: "data_api:private", type: "storage"}, to: {nbt: "append_trade.merge.sell", target: "data_api:private", type: "storage"}}']}
function data_api:command/run_command/from_array {\
    commands: [\
        'function data_api:command/modify_data/convert {nbt: "append_trade.merge.buy", return: "item", target: "data_api:private", type: "storage"}', \
        'function data_api:command/modify_data/convert {nbt: "append_trade.merge.buyB", return: "item", target: "data_api:private", type: "storage"}', \
        'function data_api:command/modify_data/convert {nbt: "append_trade.merge.sell", return: "item", target: "data_api:private", type: "storage"}']}

# Merge Data
function data_api:command/run_command/from_array {\
    commands: [\
        'data modify storage data_api:private append_trade.merge.buy.count set from storage data_api:private append_trade.value.buy.count', \
        'data modify storage data_api:private append_trade.merge.buyB.count set from storage data_api:private append_trade.value.buyB.count', \
        'data modify storage data_api:private append_trade.merge.sell.count set from storage data_api:private append_trade.value.sell.count']}
data modify storage data_api:private append_trade.modify merge from storage data_api:private append_trade.merge

# Output Data
$execute as $(villager) run data modify entity @s Offers.Recipes append from storage data_api:private append_trade.modify
execute if data storage data_api:private append_trade{villager: "@e"} as @e[type=#minecraft:villagers] run data modify entity @s Offers.Recipes append from storage data_api:private append_trade.modify
execute if data storage data_api:private append_trade{villager: "@n"} as @n[type=#minecraft:villagers] run data modify entity @s Offers.Recipes append from storage data_api:private append_trade.modify

# Close
data remove storage data_api:private append_trade