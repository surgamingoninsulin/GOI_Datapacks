#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$function data_api:command/macro/_ {command: 'tag $(target) add private.data_api.export_player'}

# Modify Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private export.from

# If Player
$execute if entity @p[tag=private.data_api.export_player] \
    run data modify storage data_api:private export.player set value {\
        action: "set", \
        nbt: "$(nbt)"}
execute if data storage data_api:private export.player run data modify storage data_api:private export.player.value set from storage data_api:private export.from
execute if data storage data_api:private export.player as @a[tag=private.data_api.export_player] run function data_api:command/modify_data/player with storage data_api:private export.player

# Close
data remove storage data_api:private export.to
tag @e remove private.data_api.export_player