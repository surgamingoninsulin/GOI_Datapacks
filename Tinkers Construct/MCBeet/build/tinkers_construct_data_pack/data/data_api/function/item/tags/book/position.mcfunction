#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.book dummy
execute as @n[type=minecraft:marker, tag=private.data_api.raycast] run tp @s ~ ~ ~
scoreboard players set *multiply private.data_api.book 100

# Prepare Scores (height)
execute store result score *height private.data_api.book run data get entity @n[type=minecraft:marker, tag=private.data_api.raycast] Pos[1] 100
function data_api:command/calculate {\
    args: {\
        operation: "divide", \
        inputs: [{score: {name: "*height", objective: "private.data_api.book"}}, 100], \
        output: {score: {name: "*height2", objective: "private.data_api.book"}}}}
scoreboard players operation *height2 private.data_api.book *= *multiply private.data_api.book
scoreboard players operation *height private.data_api.book -= *height2 private.data_api.book
# Prepare Scores (width)
$execute store result score *width private.data_api.book run data get entity @n[type=minecraft:marker, tag=private.data_api.raycast] Pos[$(mode)] 100
function data_api:command/calculate {\
    args: {\
        operation: "divide", \
        inputs: [{score: {name: "*width", objective: "private.data_api.book"}}, 100], \
        output: {score: {name: "*width2", objective: "private.data_api.book"}}}}
scoreboard players operation *width2 private.data_api.book *= *multiply private.data_api.book
scoreboard players operation *width private.data_api.book -= *width2 private.data_api.book

# If Score
$execute as @s if score *height private.data_api.book matches 51..100 if score *width private.data_api.book matches $(rangeA) run function data_api:item/tags/book/check {slot: 0}
$execute as @s if score *height private.data_api.book matches 51..100 if score *width private.data_api.book matches $(rangeB) run function data_api:item/tags/book/check {slot: 1}
$execute as @s if score *height private.data_api.book matches 51..100 if score *width private.data_api.book matches $(rangeC) run function data_api:item/tags/book/check {slot: 2}
$execute as @s if score *height private.data_api.book matches 0..50 if score *width private.data_api.book matches $(rangeA) run function data_api:item/tags/book/check {slot: 3}
$execute as @s if score *height private.data_api.book matches 0..50 if score *width private.data_api.book matches $(rangeB) run function data_api:item/tags/book/check {slot: 4}
$execute as @s if score *height private.data_api.book matches 0..50 if score *width private.data_api.book matches $(rangeC) run function data_api:item/tags/book/check {slot: 5}

# Close
scoreboard objectives remove private.data_api.book