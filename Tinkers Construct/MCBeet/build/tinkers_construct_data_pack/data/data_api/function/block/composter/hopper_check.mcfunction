#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Data
execute if data entity @s data{TransferCooldown: 0} if data block ~ ~ ~ Items[{Slot: 0b}] run function data_api:block/composter/insert_from_hopper {slot: 0}
execute if data entity @s data{TransferCooldown: 0} if data block ~ ~ ~ Items[{Slot: 1b}] run function data_api:block/composter/insert_from_hopper {slot: 1}
execute if data entity @s data{TransferCooldown: 0} if data block ~ ~ ~ Items[{Slot: 2b}] run function data_api:block/composter/insert_from_hopper {slot: 2}
execute if data entity @s data{TransferCooldown: 0} if data block ~ ~ ~ Items[{Slot: 3b}] run function data_api:block/composter/insert_from_hopper {slot: 3}
execute if data entity @s data{TransferCooldown: 0} if data block ~ ~ ~ Items[{Slot: 4b}] run function data_api:block/composter/insert_from_hopper {slot: 4}