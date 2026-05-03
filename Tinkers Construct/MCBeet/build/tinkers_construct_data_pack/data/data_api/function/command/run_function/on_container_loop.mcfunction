#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.on_container dummy
$scoreboard players set *start private.data_api.on_container $(start)

# Prepare Data
$execute store result storage data_api:private on_container_$(channel).start int 1 run scoreboard players add *start private.data_api.on_container 1

# Function
$function data_api:command/run_command/on_item {\
    command: 'execute $(context) run function $(function) {number: $(start), path: "Inventory[{Slot: $(start)b}]", slot: "container.$(start)"}', \
    slot: "container.$(start)", \
    target: "$(selected_target)", \
    type: "$(selected_type)"}

# Close
$execute if score *start private.data_api.on_container matches ..$(stop) run function data_api:command/run_function/on_container_loop with storage data_api:private on_container_$(channel)
$execute unless score *start private.data_api.on_container matches ..$(stop) run data remove storage data_api:private on_container_$(channel)
scoreboard objectives remove private.data_api.on_container