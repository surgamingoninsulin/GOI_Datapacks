#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add private.data_api.check

# If Data
$execute as @s[tag=private.data_api.check] if block ~ ~1 ~ minecraft:hopper[enabled=true, facing= down] run function data_api:command/return_item_from_hopper/macro {pos: "~ ~1 ~", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] if block ~ ~ ~-1 minecraft:hopper[enabled=true, facing= south] run function data_api:command/return_item_from_hopper/macro {pos: "~ ~ ~-1", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] if block ~ ~ ~1 minecraft:hopper[enabled=true, facing= north] run function data_api:command/return_item_from_hopper/macro {pos: "~ ~ ~1", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] if block ~1 ~ ~ minecraft:hopper[enabled=true, facing= west] run function data_api:command/return_item_from_hopper/macro {pos: "~1 ~ ~", slot: "$(slot)"}
$execute as @s[tag=private.data_api.check] if block ~-1 ~ ~ minecraft:hopper[enabled=true, facing= east] run function data_api:command/return_item_from_hopper/macro {pos: "~-1 ~ ~", slot: "$(slot)"}

# Close
$execute as @s[tag=private.data_api.check] run function data_api:command/return_item {path: "Items[{Slot: $(slot)b}]", slot: "container.$(slot)", target: "~ ~ ~", type: "block"}
tag @s remove private.data_api.check