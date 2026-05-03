#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Data Modify
data modify block ~ ~ ~ TransferCooldown set value 10

# If Data
execute if data entity @s data{TransferCooldown: 0} \
    positioned ~ ~-1 ~ \
    unless predicate data_api:misc/block/composter_full \
    positioned ~ ~1 ~ \
    run function data_api:block/composter/hopper_check
execute unless data entity @s data{TransferCooldown: 0} \
    run function data_api:command/modify_data/number/subtract {\
        nbt: "data.TransferCooldown", \
        target: "@s", \
        type: "entity", \
        value: 1}