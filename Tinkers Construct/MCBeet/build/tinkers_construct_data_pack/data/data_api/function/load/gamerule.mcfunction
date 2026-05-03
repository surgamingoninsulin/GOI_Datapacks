#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage gamerule:private gamerule.set set value "$(set)"

# Validate
data modify storage gamerule:private gamerule.inputs set value [\
    {values: ["false", "0", "0b"]}, \
    {values: ["feedback", "?", "query"]}, \
    {values: ["reset", "default"]}, \
    {values: ["true", "1", "1b"]}]
$data modify storage gamerule:private gamerule.set set from storage gamerule:private gamerule.inputs[{values: ["$(set)"]}].values[0]
execute unless data storage gamerule:private gamerule.pass run data modify storage gamerule:private gamerule.set merge value "feedback"

# Settings (false)
$execute if data storage gamerule:private gamerule{set: "feedback"} \
    if score $(name) $(objective) matches 0 \
    run tellraw @s {\
        color: "light_purple", \
        translate: "commands.gamerule.query", \
        with: [\
            "$(gamerule)", \
            "false"]}
$execute if data storage gamerule:private gamerule{set: "false"} run scoreboard players set $(name) $(objective) 0
$execute if data storage gamerule:private gamerule{set: "false"} \
    run tellraw @s {\
        color: "light_purple", \
        translate: "commands.gamerule.set", \
        with: [\
            "$(gamerule)", \
            "false"]}
# Settings (true)
$execute if data storage gamerule:private gamerule{set: "feedback"} \
    if score $(name) $(objective) matches 1 \
    run tellraw @s {\
        color: "light_purple", \
        translate: "commands.gamerule.query", \
        with: [\
            "$(gamerule)", \
            "true"]}
$execute if data storage gamerule:private gamerule{set: "true"} run scoreboard players set $(name) $(objective) 1
$execute if data storage gamerule:private gamerule{set: "true"} \
    run tellraw @s {\
        color: "light_purple", \
        translate : "commands.gamerule.set", \
        with: [\
            "$(gamerule)", \
            "true"]}
# Settings (reset)
$execute if data storage gamerule:private gamerule{set: "reset"} run function $(function) {set: "$(default)"}