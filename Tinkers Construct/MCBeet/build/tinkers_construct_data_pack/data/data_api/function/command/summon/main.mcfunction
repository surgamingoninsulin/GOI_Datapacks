#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Scores
scoreboard players add *summoned private.global.summon 1

# Function
function data_api:command/macro/summon with storage global:private summon.output
execute as @n[tag=private.global.init] run function data_api:command/macro/function with storage global:private summon.output
execute as @n[tag=private.global.init] run function data_api:command/macro/_ with storage global:private summon.output

# Modify Data
tag @e[tag=private.global.init] remove private.global.init

# Close
execute if score *summoned private.global.summon < *count private.global.summon \
    if score *summoned private.global.summon matches ..640 run function data_api:command/summon/main