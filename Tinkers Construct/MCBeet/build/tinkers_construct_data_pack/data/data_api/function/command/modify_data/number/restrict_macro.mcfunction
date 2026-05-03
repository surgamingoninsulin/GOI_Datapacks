#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Modify Data
$execute if score *value private.data_api.restrict matches $(max).. run scoreboard players set *value private.data_api.restrict $(max)
$execute if score *value private.data_api.restrict matches ..$(min) run scoreboard players set *value private.data_api.restrict $(min)