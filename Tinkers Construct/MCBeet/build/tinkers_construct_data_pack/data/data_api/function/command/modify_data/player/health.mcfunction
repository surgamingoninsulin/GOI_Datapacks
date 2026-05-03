#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score *health private.data_api.player_data run data get storage data_api:private player_data.store.Health
execute if score *health private.data_api.player_data matches ..-1 run data modify storage data_api:private player_data.store.Health set value 0
execute store result score *max_health private.data_api.player_data run attribute @s minecraft:max_health get

# Prepare Data
scoreboard players operation *health private.data_api.player_data -= *max_health private.data_api.player_data
execute store result storage data_api:private player_data.health.value int 1 run scoreboard players get *health private.data_api.player_data

# Function
execute unless score *health private.data_api.player_data matches 0 \
    run function data_api:command/run_command/as_ternary {\
        condition: "data storage data_api:private player_data.store{Health: 0}", \
        if: ["damage @s 99999999999999999999999999999999999999"], \
        unless: ["function data_api:command/modify_data/player/health_macro with storage data_api:private player_data.health"]}

# Close
effect give @s minecraft:instant_health 1 252 true