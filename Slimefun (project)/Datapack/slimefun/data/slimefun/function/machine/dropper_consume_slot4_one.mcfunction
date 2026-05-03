execute store result score #sf.count sf.state run data get block ~ ~ ~ Items[{Slot:4b}].count 1
execute if score #sf.count sf.state matches 1 run item replace block ~ ~ ~ container.4 with minecraft:air
execute if score #sf.count sf.state matches 2.. run function slimefun:machine/dropper_decrement_slot4
