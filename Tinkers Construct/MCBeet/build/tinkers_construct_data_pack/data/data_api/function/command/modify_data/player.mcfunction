#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private player_data set value {action: '$(action)', nbt: '$(nbt)', value: '$(value)'}
scoreboard objectives add private.data_api.player_data dummy
$function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.nbt set value $(nbt)'}
$function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.value set value $(value)'}

# Prepare Scores
execute store result score *path private.data_api.player_data run data get storage data_api:private player_data.nbt

# Prepare Data
$execute if score *path private.data_api.player_data matches 0 run data modify storage data_api:private player_data.ping $(action) value '$(value)'
$execute if score *path private.data_api.player_data matches 0 run function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.ping $(action) value $(value)'}
$execute unless score *path private.data_api.player_data matches 0 run function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.ping.$(nbt) set value true'}

# Modify Data
data modify storage data_api:private player_data.store set from entity @s {}
$execute if score *path private.data_api.player_data matches 0 run function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.store $(action) value \'$(value)\''}
$execute if score *path private.data_api.player_data matches 0 run function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.store $(action) value $(value)'}
$execute unless score *path private.data_api.player_data matches 0 run function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.store.$(nbt) $(action) value \'$(value)\''}
$execute unless score *path private.data_api.player_data matches 0 run function data_api:command/macro/_ {command: 'data modify storage data_api:private player_data.store.$(nbt) $(action) value $(value)'}

# Function (base)
execute if data storage data_api:private player_data.ping.Dimension run function data_api:command/modify_data/player/dimension with storage data_api:private player_data.store
execute if data storage data_api:private player_data.ping.EnderItems run function data_api:command/modify_data/player/ender_items
execute if data storage data_api:private player_data.ping.Inventory run function data_api:command/modify_data/player/inventory
execute if data storage data_api:private player_data.ping.Health run function data_api:command/modify_data/player/health
execute if data storage data_api:private player_data.ping.Pos run function data_api:command/modify_data/player/pos
execute if data storage data_api:private player_data.ping.respawn run function data_api:command/modify_data/player/respawn
execute if data storage data_api:private player_data.ping.Rotation run function data_api:command/modify_data/player/rotation
execute if data storage data_api:private player_data.ping.XpLevel run function data_api:command/modify_data/player/xp_level with storage data_api:private player_data.ping
# Function (arrays)
execute if data storage data_api:private player_data.ping.active_effects \
    run function data_api:command/modify_data/player/modify_array {\
        give: "function data_api:command/modify_data/player/active_effects", \
        context0: "null", \
        context1: "null", \
        path: "active_effects", \
        remove: "effect clear"}
execute if data storage data_api:private player_data.ping.recipeBook \
    run function data_api:command/modify_data/player/modify_array {\
        give: "function data_api:command/modify_data/player/modify_array_loop with storage data_api:private player_data.modify_array", \
        context0: "recipe give @s", \
        context1: "recipe take @s", \
        path: "recipeBook.recipes", \
        remove: "function data_api:command/modify_data/player/modify_array_remove with storage data_api:private player_data.modify_array"}
execute if data storage data_api:private player_data.ping.Tags \
    run function data_api:command/modify_data/player/modify_array {\
        give: "function data_api:command/modify_data/player/modify_array_loop with storage data_api:private player_data.modify_array", \
        context0: "tag @s add", \
        context1: "tag @s remove", \
        path: "Tags", \
        remove: "function data_api:command/modify_data/player/modify_array_remove with storage data_api:private player_data.modify_array"}
# Function (other)
execute if data storage data_api:private player_data.ping.equipment \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/player/modify_slot {path: "equipment.offhand", slot: "weapon.offhand"}', \
            'function data_api:command/modify_data/player/modify_slot {path: "equipment.head", slot: "armor.head"}', \
            'function data_api:command/modify_data/player/modify_slot {path: "equipment.chest", slot: "armor.chest"}', \
            'function data_api:command/modify_data/player/modify_slot {path: "equipment.legs", slot: "armor.legs"}', \
            'function data_api:command/modify_data/player/modify_slot {path: "equipment.feet", slot: "armor.feet"}']}
execute if data storage data_api:private player_data.ping.previousPlayerGameType \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute unless data storage data_api:private player_data.ping.playerGameType run data modify storage data_api:private player_data.ping.playerGameType set value true', \
            'execute if data storage data_api:private player_data.store{previousPlayerGameType: 0} run gamemode survival', \
            'execute if data storage data_api:private player_data.store{previousPlayerGameType: 1} run gamemode creative', \
            'execute if data storage data_api:private player_data.store{previousPlayerGameType: 2} run gamemode adventure', \
            'execute if data storage data_api:private player_data.store{previousPlayerGameType: 3} run gamemode spectator']}
execute if data storage data_api:private player_data.ping.playerGameType \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private player_data.store{playerGameType: 0} run gamemode survival', \
            'execute if data storage data_api:private player_data.store{playerGameType: 1} run gamemode creative', \
            'execute if data storage data_api:private player_data.store{playerGameType: 2} run gamemode adventure', \
            'execute if data storage data_api:private player_data.store{playerGameType: 3} run gamemode spectator']}
execute if data storage data_api:private player_data.ping.SelectedItem \
    run function data_api:command/modify_data/player/modify_slot {\
        path: "SelectedItem", \
        slot: "weapon.mainhand"}

# Close
scoreboard objectives remove private.data_api.player_data
data remove storage data_api:private player_data