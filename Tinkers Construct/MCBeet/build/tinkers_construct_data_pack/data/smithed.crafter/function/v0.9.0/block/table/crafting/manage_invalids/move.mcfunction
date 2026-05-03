####################
# Moves invalid items
####################

# Move the item slots around (only allowed recipe slots).
scoreboard players set @s smithed.data 0
execute store result score @s smithed.data if entity @s[scores={smithed.data=0}] unless block ~ ~ ~ barrel{Items:[{Slot:11b}]} run data modify block ~ ~ ~ Items[{Slot:0b}].Slot set value 11b
execute store result score @s smithed.data if entity @s[scores={smithed.data=0}] unless block ~ ~ ~ barrel{Items:[{Slot:13b}]} run data modify block ~ ~ ~ Items[{Slot:0b}].Slot set value 13b

# If things are still invalid, throw them out.
execute if entity @s[predicate=smithed.crafter:block/table/invalid_items] run function smithed.crafter:v0.9.0/block/table/crafting/manage_invalids/export