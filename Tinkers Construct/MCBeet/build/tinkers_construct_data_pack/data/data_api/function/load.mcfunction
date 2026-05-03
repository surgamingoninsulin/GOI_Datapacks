#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard objectives add data_api dummy

# Prepare Data
function data_api:command/macro/_ {command: 'gamerule maxCommandForkCount 2147483647'}
function data_api:command/macro/_ {command: 'gamerule max_command_forks 2147483647'}
function data_api:command/macro/_ {command: 'gamerule maxCommandChainLength 2147483647'}
function data_api:command/macro/_ {command: 'gamerule max_command_sequence_length 2147483647'}

# Function
execute unless score *update data_api matches 11000 \
    run function data_api:load/main {\
        update: 11000, \
        version: 12111}

# Schedule
execute if score *update data_api matches 11000 run schedule function data_api:schedule_5t 5t
execute if score *update data_api matches 11000 run schedule function data_api:schedule_20t 1s

# Close
execute if score *load data_api matches 1 \
    if score *load_text data_api matches 1 \
    run function data_api:load/feedback {\
        build: "1.10.0", \
        minecraft: "1.21.5(11)"}
execute unless score *load data_api matches 1 run function data_api:load/loop