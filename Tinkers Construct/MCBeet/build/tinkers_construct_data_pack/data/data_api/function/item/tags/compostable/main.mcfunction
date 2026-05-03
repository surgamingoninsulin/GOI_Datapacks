#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tag @s add private.data_api.check

# If Data
execute if data entity @s[tag=private.data_api.check] SelectedItem run function data_api:item/tags/compostable/insert {slot: "mainhand"}
execute if data entity @s[tag=private.data_api.check] equipment.offhand run function data_api:item/tags/compostable/insert {slot: "offhand"}

# Close
tag @s remove private.data_api.check