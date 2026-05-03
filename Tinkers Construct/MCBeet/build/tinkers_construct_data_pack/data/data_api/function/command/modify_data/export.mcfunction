#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private export set value {from: $(from), to: $(to)}
scoreboard objectives add private.data_api.export dummy

# Prepare Data
function data_api:command/set_target_selectors {\
    nbt: "export.from", \
    target: "data_api:private", \
    type: "storage"}
function data_api:command/set_target_selectors {\
    nbt: "export.to", \
    target: "data_api:private", \
    type: "storage"}
execute if data storage data_api:private export.from.nbt run function data_api:command/modify_data/export/set_from with storage data_api:private export.from

# Export Data
execute if data storage data_api:private export.to.chiseled_bookshelf run function data_api:command/modify_data/export/to_chiseled_bookshelf with storage data_api:private export.to
execute if data storage data_api:private export.to.container run function data_api:command/modify_data/export/to_container with storage data_api:private export.to
execute if data storage data_api:private export.to.ender_chest run function data_api:command/modify_data/export/to_ender_chest with storage data_api:private export.to
execute if data storage data_api:private export.to.nbt run function data_api:command/modify_data/export/copy_data with storage data_api:private export.to
execute if data storage data_api:private export.to.inventory run function data_api:command/modify_data/export/to_inventory with storage data_api:private export.to
execute if data storage data_api:private export.to.score run function data_api:command/modify_data/export/to_score with storage data_api:private export.to.score
execute if data storage data_api:private export.to.slot run function data_api:command/modify_data/export/to_slot with storage data_api:private export.to

# Close
scoreboard objectives remove private.data_api.export
data remove storage data_api:private export