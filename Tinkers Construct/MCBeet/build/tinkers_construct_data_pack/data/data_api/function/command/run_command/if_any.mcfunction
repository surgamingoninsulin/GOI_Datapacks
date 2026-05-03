#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private if_any set value {\
    list: $(conditions), \
    pass: false}

# Prepare Data
data modify storage data_api:private if_any.check set from storage data_api:private if_any.list[0]
data remove storage data_api:private if_any.list[0]

# Function
execute if data storage data_api:private if_any.check run function data_api:command/run_command/if_any_loop with storage data_api:private if_any

# Output Command
$execute if data storage data_api:private if_any{pass: true} run function data_api:command/run_command/from_array {commands: $(commands)}

# Close
data remove storage data_api:private if_any