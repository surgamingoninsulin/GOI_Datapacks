#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private from_array.list set value $(commands)
data modify storage data_api:private from_array.command set from storage data_api:private from_array.list[0]

# Prepare Data
data modify storage data_api:private from_array merge value {\
    nbt: "from_array", \
    target: "data_api:private", \
    type: "storage", \
    value: "data_api:command/run_command/from_array_loop"}
execute store result storage data_api:private from_array.channel int 1 run scoreboard players add *channels data_api 1

# Function
execute if data storage data_api:private from_array.list[1] run function data_api:command/run_function/with_channel with storage data_api:private from_array
execute unless data storage data_api:private from_array.list[1] run function data_api:command/macro/_ with storage data_api:private from_array

# Close
data remove storage data_api:private from_array