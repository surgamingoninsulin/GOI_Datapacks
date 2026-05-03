#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private player_data.modify_array set value {amplifier: 0, duration: 600, show_particles: true}
data modify storage data_api:private player_data.modify_array merge from storage data_api:private player_data.store.active_effects[0]

# Prepare Data
function data_api:command/run_command/if_any {\
    commands: ['data modify storage data_api:private player_data.modify_array.hide_particles set value "true"'], \
    conditions: [\
        'if data storage data_api:private player_data.modify_array{show_particles: "false"}', \
        'if data storage data_api:private player_data.modify_array{show_particles: false}', \
        'if data storage data_api:private player_data.modify_array{show_particles: 0}']}
function data_api:command/run_command/if_any {\
    commands: ['data modify storage data_api:private player_data.modify_array.hide_particles set value "false"'], \
    conditions: [\
        'if data storage data_api:private player_data.modify_array{show_particles: "true"}', \
        'if data storage data_api:private player_data.modify_array{show_particles: true}', \
        'if data storage data_api:private player_data.modify_array{show_particles: 1}']}

# Modify Scores
scoreboard players set *multiply private.data_api.player_data 20
execute store result score *effect0 private.data_api.player_data run data get storage data_api:private player_data.modify_array.duration
execute store result score *effect1 private.data_api.player_data run data get storage data_api:private player_data.modify_array.duration
execute if score *effect0 private.data_api.player_data matches 2.. \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'scoreboard players operation *effect0 private.data_api.player_data %= *multiply private.data_api.player_data', \
            'execute if score *effect0 private.data_api.player_data matches 10.. run scoreboard players add *effect1 private.data_api.player_data 20', \
            'execute if score *effect1 private.data_api.player_data matches 2..19 run scoreboard players set *effect1 private.data_api.player_data 20', \
            'execute store result storage data_api:private player_data.modify_array.duration int 0.05 run scoreboard players get *effect1 private.data_api.player_data']}

# Modify Data
execute if data storage data_api:private player_data.modify_array{duration: -1} run data modify storage data_api:private player_data.modify_array.duration set value "infinite"

# Function
execute if data storage data_api:private player_data.store.active_effects[0] run function data_api:command/macro/effect with storage data_api:private player_data.modify_array

# Close
data remove storage data_api:private player_data.store.active_effects[0]
execute if data storage data_api:private player_data.store.active_effects[0] run function data_api:command/modify_data/player/active_effects