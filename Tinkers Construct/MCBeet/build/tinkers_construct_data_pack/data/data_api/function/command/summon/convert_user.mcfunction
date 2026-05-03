#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard players add *summoned private.global.summon 1
data modify storage global:private summon.nbt merge value {action: "append", nbt: "summon.user.nbt", value: false}
data modify storage global:private summon.user set from storage global:private summon.output

# Prepare Data
data modify storage global:private summon.user_data set from entity @s {}
data modify storage global:private summon.nbt.value set from storage global:private summon.user_data
execute if data storage global:private summon.user_data.Passengers \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute on passengers if data entity @s item.components."minecraft:custom_data".custom_entity_data run kill @s', \
            'data remove storage global:private summon.user_data.Passengers']}

# Merge NBT
function data_api:command/summon/nbt with storage global:private summon.nbt
data remove storage global:private summon.user.nbt.UUID

# Set Passengers
execute if data storage global:private summon.user.nbt.Passengers[0] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/summon/passengers', \
            'data modify storage global:private summon.user.nbt.Passengers set from storage global:private summon.passengers']}

# Set Type
function data_api:command/summon/type with storage global:private summon.user
execute if data storage global:private summon{return: ["matched_type"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.user.position set value "~ -100 ~"', \
            'function data_api:command/macro/summon with storage global:private summon.user', \
            'execute as @e[tag=private.global.passengers] run ride @s dismount', \
            'execute as @e[tag=private.global.passengers] run ride @s mount @n[tag=summon.user, tag=!private.global.init]', \
            'execute as @n[tag=private.global.init] run function data_api:entity/remove', \
            'data modify entity @s {} merge from storage global:private summon.user.nbt']}
execute unless data storage global:private summon{return: ["matched_type"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage global:private summon.user.position set value "~ ~ ~"', \
            'execute as @s at @s run function data_api:command/macro/summon with storage global:private summon.user', \
            'tag @s add summon.remove']}

# Function
execute as @n[tag=private.global.init] run function data_api:command/macro/function with storage global:private summon.user
execute as @n[tag=private.global.init] run function data_api:command/macro/_ with storage global:private summon.user

# Modify Scores
execute if score *count private.global.summon matches 1.. run scoreboard players set *pass private.global.summon 13

# Close
tag @e[tag=private.global.passengers] remove private.global.passengers
tag @e[tag=private.global.init] remove private.global.init