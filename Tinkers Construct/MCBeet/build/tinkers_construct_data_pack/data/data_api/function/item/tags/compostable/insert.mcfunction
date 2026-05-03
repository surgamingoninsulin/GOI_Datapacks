#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private compostable set value {\
    chance: 30, \
    hand: "$(slot)"}

# Prepare Data
$execute if items entity @s weapon.$(slot) #data_api:compost/all \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if items entity @s weapon.$(slot) #data_api:compost/30 run data modify storage data_api:private compostable.chance set value 30', \
            'execute if items entity @s weapon.$(slot) #data_api:compost/50 run data modify storage data_api:private compostable.chance set value 50', \
            'execute if items entity @s weapon.$(slot) #data_api:compost/65 run data modify storage data_api:private compostable.chance set value 65', \
            'execute if items entity @s weapon.$(slot) #data_api:compost/85 run data modify storage data_api:private compostable.chance set value 85', \
            'execute if items entity @s weapon.$(slot) #data_api:compost/100 run data modify storage data_api:private compostable.chance set value 100']} 

# Copy Data
function data_api:command/run_command/as_ternary {\
    condition: 'data storage data_api:private compostable{hand: "mainhand"}', \
    if: ['data modify storage data_api:private compostable.chance set from entity @s SelectedItem.components."minecraft:custom_data".compostable.chance'], \
    unless: ['data modify storage data_api:private compostable.chance set from entity @s equipment.offhand.components."minecraft:custom_data".compostable.chance']}

# Revoke Data
$execute unless items entity @s weapon.$(slot) #data_api:compost/all \
    unless items entity @s weapon.$(slot) *[minecraft:custom_data~{compostable: {}}] \
    run data remove storage data_api:private compostable.chance

# Function
$execute if data storage data_api:private compostable.chance \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'tag @s remove private.data_api.check', \
            'execute at @n[type=minecraft:interaction, tag=private.data_api.target] positioned ~ ~0.5 ~ align xyz run function data_api:block/composter/raise_compost_level_with_chance with storage data_api:private compostable', \
            'item modify entity @s[gamemode=!creative] weapon.$(slot) {"add": true, "count": -1, "function": "minecraft:set_count"}']}

# Close
data remove storage data_api:private compostable