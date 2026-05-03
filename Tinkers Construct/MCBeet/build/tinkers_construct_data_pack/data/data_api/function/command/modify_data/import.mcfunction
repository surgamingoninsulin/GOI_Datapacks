#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private import set value {from: $(from), to: $(to)}
scoreboard objectives add private.data_api.import dummy

# Set Target Selectors
function data_api:command/set_target_selectors {nbt: "import.from", target: "data_api:private", type: "storage"}
function data_api:command/set_target_selectors {nbt: "import.to", target: "data_api:private", type: "storage"}

# Prepare Data
data modify storage data_api:private import.from.ping set value true
execute if data storage data_api:private import.from.nbt run function data_api:command/modify_data/import/copy_data with storage data_api:private import.from

# Prepare Data (chance)
execute if data storage data_api:private import.from.chance \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private import.from.chance_store set value {min: 0, max: 1000000000, mode: chance}', \
            'execute store result storage data_api:private import.from.chance_store.value int 1 run data get storage data_api:private import.from.chance 1000000000', \
            'function data_api:command/modify_data/number/restrict {nbt: "import.from.chance".value, range: [0, 1000000000], target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/return/return_number {nbt: "import.from.chance", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private import.from.chance \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private import.from{chance: ["number"]}', \
        if: [\
            "execute if data storage data_api:private import.from.chance_store{value: 0} run data modify storage data_api:private import.from set value false", \
            "execute if data storage data_api:private import.from.chance_store{value: 1000000000} run data modify storage data_api:private import.from set value true"], \
        unless: ["data remove storage data_api:private import.from.chance_store"]}
# Prepare Data (color)
execute if data storage data_api:private import.from.color unless data storage data_api:private import.from.return run data modify storage data_api:private import.from.return set value "rgb"
# Prepare Data (loot)
execute if data storage data_api:private import.from.loot_table unless data storage data_api:private import.from.loot run data modify storage data_api:private import.from.loot set from storage data_api:private import.from.loot_table
# Prepare Data (range)
data remove storage data_api:private import.from.range_store
function data_api:command/run_command/if_any {\
    commands: [\
        'data modify storage data_api:private import.from.range_store.max set from storage data_api:private import.from.max', \
        'data modify storage data_api:private import.from.range_store.min set from storage data_api:private import.from.min', \
        'data modify storage data_api:private import.from.range_store set from storage data_api:private import.from.range', \
        'data remove storage data_api:private import.from.range'], \
    conditions: [\
        'if data storage data_api:private import.from.max', \
        'if data storage data_api:private import.from.min', \
        'if data storage data_api:private import.from.range']}
execute if data storage data_api:private import.from.range_store \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private import.from.range set from storage data_api:private import.from.range_store', \
            'function data_api:command/modify_data/return/return_range {nbt: "import.from.range", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private import.from{range: ["range"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/number/normalize_range {nbt: "import.from.range_store", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private import.from.range_store merge value {value: 0, mode: "range"}']}
            
# Import Data
execute if data storage data_api:private import.from.chance_store run function data_api:command/modify_data/import/from_random with storage data_api:private import.from.chance_store
execute if data storage data_api:private import.from.color run function data_api:command/modify_data/import/color with storage data_api:private import.from
execute if data storage data_api:private import.from.entity_id run function data_api:command/modify_data/import/entity_id with storage data_api:private import.from
execute if data storage data_api:private import.from.function run function data_api:command/macro/function with storage data_api:private import.from
execute if data storage data_api:private import.from.id run data remove storage data_api:private import.from.ping
execute if data storage data_api:private import.from.loot run function data_api:command/modify_data/import/from_loot with storage data_api:private import.from
execute if data storage data_api:private import.from.range_store run function data_api:command/modify_data/import/from_random with storage data_api:private import.from.range_store
execute if data storage data_api:private import.from.score run function data_api:command/modify_data/import/from_score with storage data_api:private import.from.score
execute if data storage data_api:private import.from.slot run function data_api:command/modify_data/import/from_slot with storage data_api:private import.from

# Output Data
execute unless data storage data_api:private import.from{ping: true} run function data_api:command/modify_data/import/set_to with storage data_api:private import.to

# Close
scoreboard objectives remove private.data_api.import
data remove storage data_api:private import