#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score *total private.data_api.export run data get storage data_api:private export.items.list[0].count
execute store result score *item private.data_api.export run data get storage data_api:private export.items.list[0].count
execute store result score *count private.data_api.export run data get storage data_api:private export.items.value.count

# Modify Data
execute store result storage data_api:private export.items.query.count int 1 run scoreboard players operation *total private.data_api.export += *count private.data_api.export

# Unless Overflow
execute unless score *total private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.query.count int 1 run scoreboard players get *total private.data_api.export
execute unless score *total private.data_api.export > *max_stack_size private.data_api.export run data modify storage data_api:private export.items.value.count set value 0

# If Overflow
execute if score *total private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.query.count int 1 run scoreboard players get *max_stack_size private.data_api.export
execute if score *total private.data_api.export > *max_stack_size private.data_api.export store result storage data_api:private export.items.value.count int 1 run scoreboard players operation *total private.data_api.export -= *max_stack_size private.data_api.export

# Output Data
execute if data storage global:private give run data modify storage global:private give.playsound set value true
$data modify storage data_api:private export.value[{Slot: $(Slot)b}] set from storage data_api:private export.items.query