#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private from_pool.list set value $(commands)

# Prepare Data
data modify storage data_api:private from_pool.random.min set value 0
execute store result storage data_api:private from_pool.random.max int 1 if data storage data_api:private from_pool.list[]
function data_api:command/modify_data/number/subtract {\
    nbt: "from_pool.random.max", \
    target: "data_api:private", \
    type: "storage", \
    value: 1}
function data_api:command/modify_data/import {\
    from: {\
        nbt: "from_pool.random", \
        target: "data_api:private", \
        type: "storage"}, \
    to: {\
        nbt: "from_pool.random", \
        target: "data_api:private", \
        type: "storage"}}

# Function
function data_api:command/run_command/from_pool_macro with storage data_api:private from_pool

# Close
data remove storage data_api:private from_pool