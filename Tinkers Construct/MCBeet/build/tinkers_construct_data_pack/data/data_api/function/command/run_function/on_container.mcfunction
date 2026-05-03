#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private on_container set value {\
    context: '$(context)', \
    function: '$(function)', \
    nbt: 'on_container', \
    path: '$(path)', \
    start: $(start), \
    selected_target: '$(target)', \
    selected_type: '$(type)', \
    target: 'data_api:private', \
    type: 'storage', \
    stop: $(stop), \
    value: 'data_api:command/run_function/on_container_loop'}

# Prepare Data
execute store result storage data_api:private on_container.channel int 1 run scoreboard players add *channels data_api 1
function data_api:command/run_function/with_channel with storage data_api:private on_container

# Close
data remove storage data_api:private on_container