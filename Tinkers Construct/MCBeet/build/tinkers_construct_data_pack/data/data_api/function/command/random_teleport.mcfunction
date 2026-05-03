#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
# (Note: radius default is 8)

# Playsound
$playsound $(sound) player @a ~ ~ ~

# Teleport
$spreadplayers ~ ~ 1 $(radius) false @s

# Effect 
$execute at @s run particle $(particle) ~ ~1 ~ 0.3 0.4 0.3 0.1 100 normal