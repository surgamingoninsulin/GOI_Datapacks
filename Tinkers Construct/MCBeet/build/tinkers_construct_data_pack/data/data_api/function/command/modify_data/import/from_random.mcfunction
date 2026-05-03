#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private import.mode set value "$(mode)"

# Modify Scores
$execute store result score *random private.data_api.import run random value $(min)..$(max)
$scoreboard players set *random_value private.data_api.import $(value)

# Output Data (chance)
execute if data storage data_api:private import{mode: "chance"} \
    run function data_api:command/run_command/as_ternary {\
        condition: "score *random private.data_api.import <= *random_value private.data_api.import", \
        if: ["data modify storage data_api:private import.from set value true"], \
        unless: ["data modify storage data_api:private import.from set value false"]}
# Output Data (range)
execute if data storage data_api:private import{mode: "range"} \
    store result storage data_api:private import.from int 1 \
    run scoreboard players get *random private.data_api.import