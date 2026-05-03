#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$execute $(check) run data modify storage data_api:private if_any.pass set value true

# Modify Data
data remove storage data_api:private if_any.check
data modify storage data_api:private if_any.check set from storage data_api:private if_any.list[0]

# Close
data remove storage data_api:private if_any.list[0]
execute if data storage data_api:private if_any{pass: false} \
    if data storage data_api:private if_any.check \
    run function data_api:command/run_command/if_any_loop with storage data_api:private if_any