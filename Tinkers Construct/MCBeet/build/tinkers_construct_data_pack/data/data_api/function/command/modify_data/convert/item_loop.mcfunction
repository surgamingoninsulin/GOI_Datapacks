#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private convert.insert set from storage data_api:private convert.list[0]
data remove storage data_api:private convert.list[0]

# Modify Data
execute unless data storage data_api:private convert{insert: ":"} run data modify storage data_api:private convert.store append from storage data_api:private convert.insert
execute unless data storage data_api:private convert.list[0] run data modify storage data_api:private convert.insert set value ":"

# Move Data
execute if data storage data_api:private convert{insert: ":"} \
    run function data_api:command/modify_data/array/to_string {\
        nbt: "convert.store", \
        target: "data_api:private", \
        type: "storage"}
execute if data storage data_api:private convert{insert: ":"} run data modify storage data_api:private convert.output append from storage data_api:private convert.store
execute if data storage data_api:private convert{insert: ":"} run data remove storage data_api:private convert.store

# Close
execute if data storage data_api:private convert.list[0] run function data_api:command/modify_data/convert/item_loop