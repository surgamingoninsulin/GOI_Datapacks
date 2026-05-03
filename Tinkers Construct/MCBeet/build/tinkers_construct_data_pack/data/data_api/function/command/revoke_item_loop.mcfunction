#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data remove storage data_api:private revoke.query
data modify storage data_api:private revoke.query set from storage data_api:private revoke.return[0]

# Prepare Data
execute if data storage data_api:private revoke.query{} \
    unless data storage data_api:private revoke.query.id \
    run function data_api:command/modify_data/import {\
        from: {\
            nbt: "revoke.query", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {\
            nbt: "revoke.query", \
            target: "data_api:private", \
            type: "storage"}}
execute if data storage data_api:private revoke.query \
    run function data_api:command/modify_data/convert {\
        nbt: "revoke.query", \
        return: "item", \
        target: "data_api:private", \
        type: "storage"}
data modify storage data_api:private revoke.query.count set from storage data_api:private revoke.return[0].count

# Function
execute if data storage data_api:private revoke.query.id \
    run function data_api:command/modify_data/export {\
        from: {\
            nbt: "revoke.query", \
            target: "data_api:private", \
            type: "storage"}, \
        to: {inventory: "@s"}}

# Close
data remove storage data_api:private revoke.return[0]
execute if data storage data_api:private revoke.return[] run function data_api:command/revoke_item_loop