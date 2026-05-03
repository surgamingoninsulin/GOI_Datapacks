#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard players reset *total private.data_api.entities

# Modify Score
$execute as @e$(type) run scoreboard players add *total private.data_api.entities 1
execute if score *total private.data_api.entities matches 1.. run scoreboard players set *check private.data_api.entities 1

# Tellraw
$execute if score *total private.data_api.entities matches 1.. \
    run tellraw @s {\
        color: "gold", \
        translate: "- $(name): %s", \
        with: [{score: {name: "*total", objective: "private.data_api.entities"}}]}

# Close
$tag @e$(type) add private.data_api.checked