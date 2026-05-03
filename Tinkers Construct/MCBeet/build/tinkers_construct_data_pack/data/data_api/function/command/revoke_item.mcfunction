#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
scoreboard objectives add private.data_api.return dummy
$data modify storage data_api:private revoke.return set value $(return)

# Modify Data
$execute store result score *count private.data_api.return run clear @s $(item) 0
execute if data storage data_api:private revoke.return[] \
    if score *count private.data_api.return matches 1.. \
    run function data_api:command/revoke_item_loop
scoreboard players remove *count private.data_api.return 1
$clear @s $(item) 1

# Close
data remove storage data_api:private revoke
$execute if score *count private.data_api.return matches 1.. \
    run function data_api:command/revoke_item {\
        item: '$(item)', \
        return: '$(return)', \
        sound: "$(sound)", \
        text: $(text)}
$execute if score *count private.data_api.return matches 0 \
    run function data_api:command/tell {\
        sound: "$(sound)", \
        text: $(text)}
scoreboard objectives remove private.data_api.return