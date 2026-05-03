#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private from_array_$(channel).command set from storage data_api:private from_array_$(channel).list[0]
$data modify storage data_api:private from_array_$(channel).command set from storage data_api:private from_array_$(channel).list[0].run_command

# Function
$function data_api:command/macro/_ with storage data_api:private from_array_$(channel)

# Close
$data remove storage data_api:private from_array_$(channel).list[0]
$execute unless data storage data_api:private from_array_$(channel).list[0] run data remove storage data_api:private from_array_$(channel)
$execute if data storage data_api:private from_array_$(channel).list[0] run function data_api:command/run_command/from_array_loop with storage data_api:private from_array_$(channel)