#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result storage data_api:private export.start int 1 run scoreboard players add *start private.data_api.export 1
data remove storage data_api:private export.items.insert

# Check Give Pop
$execute unless data storage data_api:private export.value[{Slot: $(start)b}] run execute if data storage global:private give run data modify storage global:private give.playsound set value true

# Modify Data
$execute unless data storage data_api:private export.value[{Slot: $(start)b}] run data modify storage data_api:private export.items.insert set from storage data_api:private export.items.check
$execute unless data storage data_api:private export.value[{Slot: $(start)b}] store result score *count private.data_api.export run data get storage data_api:private export.items.value.count

# Unless Overflow
execute if data storage data_api:private export.items.insert unless score *count private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.insert.count int 1 run scoreboard players get *count private.data_api.export
execute if data storage data_api:private export.items.insert unless score *count private.data_api.export > *max_stack_size private.data_api.export run data modify storage data_api:private export.items.value.count set value 0

# If Overflow
execute if data storage data_api:private export.items.insert if score *count private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.insert.count int 1 run scoreboard players get *max_stack_size private.data_api.export
execute if data storage data_api:private export.items.insert if score *count private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.value.count int 1 run scoreboard players operation *count private.data_api.export -= *max_stack_size private.data_api.export

# Output Data
$execute if data storage data_api:private export.items.insert run data modify storage data_api:private export.items.insert.Slot set value $(start)b
execute if data storage data_api:private export.items.insert run data modify storage data_api:private export.value append from storage data_api:private export.items.insert

# Close
execute unless data storage data_api:private export.items.value{count: 0} unless score *start private.data_api.export > *container_size private.data_api.export run function data_api:command/modify_data/export/items_insert with storage data_api:private export