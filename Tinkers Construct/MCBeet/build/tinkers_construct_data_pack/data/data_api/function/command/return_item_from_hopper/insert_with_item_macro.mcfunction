#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Calculate
$function data_api:command/calculate {args: {\
     inputs: [\
        {block: "~ ~ ~", nbt: "Items[{Slot: $(slot)b}].count"}, \
        {block: "$(pos)", nbt: "Items[{Slot: $(hopper_slot)b}].count"}], \
     output: {\
        score: {\
            name: "*count", \
            objective: "private.data_api.insert_item"}}}}
function data_api:command/calculate {args: {\
    operation: "subtract", \
    inputs: [\
        {score: {name: "*count", objective: "private.data_api.insert_item"}}, \
        64], \
    output: {\
        score: {\
            name: "*count2", \
            objective: "private.data_api.insert_item"}}}}
execute if score *count private.data_api.insert_item matches 65.. run scoreboard players set *count private.data_api.insert_item 64

# Modify Data
$execute store result block $(pos) Items[{Slot: $(hopper_slot)b}].count int 1 run scoreboard players get *count private.data_api.insert_item
$execute store result block ~ ~ ~ Items[{Slot: $(slot)b}].count int 1 run scoreboard players get *count2 private.data_api.insert_item

# Close
$execute if score *count2 private.data_api.insert_item matches ..0 run item replace block ~ ~ ~ container.$(slot) with minecraft:air
$execute unless data block ~ ~ ~ Items[{Slot: $(slot)b}] run tag @s remove private.data_api.check