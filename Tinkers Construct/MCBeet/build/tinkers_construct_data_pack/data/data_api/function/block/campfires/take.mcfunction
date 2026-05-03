#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Function
$execute as @s[tag=!private.data_api.check] run function data_api:block/campfires/recipe {slot: "$(slot)"}

# Close
$data remove entity @s data.Items[{Slot: $(slot)b}]
tag @s remove private.data_api.check