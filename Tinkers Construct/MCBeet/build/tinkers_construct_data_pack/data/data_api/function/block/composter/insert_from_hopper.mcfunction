#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private composter set value {chance: 30}

# Prepare Data
$execute if items block ~ ~ ~ container.$(slot) #data_api:compost/all \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if items block ~ ~ ~ container.$(slot) #data_api:compost/30 run data modify storage data_api:private composter.chance set value 30', \
            'execute if items block ~ ~ ~ container.$(slot) #data_api:compost/50 run data modify storage data_api:private composter.chance set value 50', \
            'execute if items block ~ ~ ~ container.$(slot) #data_api:compost/65 run data modify storage data_api:private composter.chance set value 65', \
            'execute if items block ~ ~ ~ container.$(slot) #data_api:compost/85 run data modify storage data_api:private composter.chance set value 85', \
            'execute if items block ~ ~ ~ container.$(slot) #data_api:compost/100 run data modify storage data_api:private composter.chance set value 100']} 

# Copy Data
$data modify storage data_api:private composter.chance set from block ~ ~ ~ Items[{Slot: $(slot)b}].components."minecraft:custom_data".compostable.chance

# Revoke Data
$execute unless items block ~ ~ ~ container.$(slot) #data_api:compost/all \
    unless items block ~ ~ ~ container.$(slot) *[minecraft:custom_data~{compostable: {}}] \
    run data remove storage data_api:private composter.chance

# Function
$execute if data storage data_api:private composter.chance \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify entity @s data.TransferCooldown set value 8', \
            'execute positioned ~ ~-1 ~ run function data_api:block/composter/raise_compost_level_with_chance with storage data_api:private composter', \
            'item modify block ~ ~ ~ container.$(slot) {"add": true, "count": -1, "function": "minecraft:set_count"}']}

# Close
data remove storage data_api:private composter