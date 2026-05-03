#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private return_item set value {position: "~ ~ ~", type: "minecraft:item"}
$data modify storage data_api:private return_item.nbt.Item set from $(type) $(target) $(path)

# Summon
tag @p[distance=..6] add private.data_api.player
execute if entity @a[tag=private.data_api.player] at @a[tag=private.data_api.player] run function data_api:command/macro/summon with storage data_api:private return_item
execute unless entity @a[tag=private.data_api.player] run function data_api:command/macro/summon with storage data_api:private return_item
tag @a remove private.data_api.player

# Close
$item replace $(type) $(target) $(slot) with minecraft:air
data remove storage data_api:private return_item