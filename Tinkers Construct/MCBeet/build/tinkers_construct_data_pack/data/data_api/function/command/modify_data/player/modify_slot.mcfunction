#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$execute if data storage data_api:private player_data.store.$(path) run tag @s add private.data_api.container_replace
$execute as @s[tag=!private.data_api.container_replace] run item replace entity @s $(slot) with minecraft:air

# Modify Data
execute as @s[tag=private.data_api.container_replace] run summon minecraft:item_display ~ -100 ~ {Tags: ["private.data_api.set_player"]}
$execute as @s[tag=private.data_api.container_replace] run data modify entity @n[type=minecraft:item_display, tag=private.data_api.set_player] item set from storage data_api:private player_data.store.$(path)
$execute as @s[tag=private.data_api.container_replace] run item replace entity @s $(slot) from entity @n[type=minecraft:item_display, tag=private.data_api.set_player] contents

# Close
execute as @s[tag=private.data_api.container_replace] run kill @e[type=minecraft:item_display, tag=private.data_api.set_player]
tag @s remove private.data_api.container_replace