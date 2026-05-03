#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
effect give @s minecraft:invisibility infinite 0 true
tp @s ~ -1000 ~

# Modify Data
data modify entity @s DeathLootTable set value "null"
data modify entity @s NoAI set value false
data modify entity @s NoGravity set value false
data modify entity @s Owner set value [I; 0, 0, 0, 0]
data remove entity @s Tags

# Close
kill @s