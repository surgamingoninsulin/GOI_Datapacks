scoreboard players remove #sf.count sf.state 1
execute store result block ~ ~ ~ Items[{Slot:4b}].count byte 1 run scoreboard players get #sf.count sf.state
