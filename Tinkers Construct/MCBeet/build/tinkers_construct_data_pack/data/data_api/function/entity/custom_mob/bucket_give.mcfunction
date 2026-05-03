#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
summon minecraft:item ~ -100 ~ {Item: {id: "minecraft:stone"}, Tags: ["private.data_api.bucket_data"]}
data modify storage data_api:private bucket set from entity @n[type=#minecraft:display_entities, tag=private.data_api.bucket] item.components."minecraft:custom_data".custom_entity_data.bucket

# Prepare Data
execute if data storage data_api:private bucket{} \
    unless data storage data_api:private bucket.id \
    run function data_api:command/modify_data/import {\
        from: {\
            nbt: "bucket", \
            target: "data_api:storage", \
            type: "storage"}, \
        to: {\
            nbt: "bucket", \
            target: "data_api:storage", \
            type: "storage"}}
function data_api:command/modify_data/convert {\
    nbt: "bucket", \
    return: "item", \
    target: "data_api:private", \
    type: "storage"}

# Modify Data
item replace entity @n[type=minecraft:item, tag=private.data_api.bucket_data] contents from entity @s contents
execute if data storage data_api:private bucket run data modify entity @n[type=minecraft:item, tag=private.data_api.bucket_data] Item merge from storage data_api:private bucket
item replace entity @s contents from entity @n[type=minecraft:item, tag=private.data_api.bucket_data] contents

# Close
kill @e[type=minecraft:item, tag=private.data_api.bucket_data]
data remove storage data_api:private bucket