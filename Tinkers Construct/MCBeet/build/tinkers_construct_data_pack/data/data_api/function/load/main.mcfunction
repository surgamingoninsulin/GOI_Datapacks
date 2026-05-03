#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
tellraw GenMode {color: "red", translate: "update.data_api.mismatch"}

# Storages
function data_api:load/storages

# Objectives
function data_api:command/run_function/with_array {\
    function: "data_api:load/objective", \
    inputs: [\
        {name: "adv.trigger", trigger: "dummy"}, \
        {name: "entity.data_api.villager_level", trigger: "dummy"}, \
        {name: "item.data_api.dropped_item", trigger: "dummy"}, \
        {name: "item.data_api.player_hurt", trigger: "minecraft.custom:minecraft.damage_taken"}, \
        {name: "item.hand_used", trigger: "dummy"}, \
        {name: "item.slot_used", trigger: "dummy"}, \
        {name: "set.light", trigger: "dummy"}, \
        {name: "tell.priority", trigger: "dummy"}, \
        {name: "timer.data_api.hand_cooldown", trigger: "dummy"}]}

# Settings
function data_api:command/run_function/with_array {\
    function: "data_api:load/setting", \
    inputs: [\
        {default: 0, name: "*block_entities", objective: "data_api", range: "0..1"}, \
        {default: 0, name: "*debug_mode", objective: "data_api", range: "0..1"}, \
        {default: 1, name: "*load_text", objective: "data_api", range: "0..1"}]}

# Close
$scoreboard players set *minecraft data_api $(version)
$scoreboard players set *update data_api $(update)