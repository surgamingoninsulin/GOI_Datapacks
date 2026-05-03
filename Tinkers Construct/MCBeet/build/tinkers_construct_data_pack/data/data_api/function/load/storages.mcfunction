#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
function data_api:command/run_function/with_array {\
    function: "data_api:command/modify_data/trim", \
    inputs: [\
        '{nbt: [block_entities, [{pack: "mojang:minecraft"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [color_values, [{pack: "mojang:minecraft"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [components, [{pack: "genmode:data_api"}]], target: "global:store", type: "storage"}', \
        '{nbt: [data_types, [{pack: "genmode:data_api"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [entities, [{pack: "genmode:data_api"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [item_tags, [{pack: "mojang:minecraft"}]], target: "data_api:store", type: "storage"}', \
        '{nbt: [villager_level_up, [{pack: "genmode:data_api"}]], target: "data_api:store", type: "storage"}']}
function data_api:load/data_types

# Modify Storage (block_entities)
function data_api:command/run_function/with_array {\
    function: "data_api:load/block_entity", \
    inputs: [\
        '{data: {Triggers: [7001000, 7001001, 7001002]}, id: "anvil"}', \
        '{data: {tags: ["#minecraft:furnaces"]}, id: "blast_furnace"}', \
        '{data: {tags: ["#minecraft:campfires"]}, id: "campfire"}', \
        '{data: {}, id: "cauldron"}', \
        '{data: {item_count: 0, TransferCooldown: 0}, id: "chiseled_bookshelf"}', \
        '{data: {TransferCooldown:0}, id: "composter"}', \
        '{data: {Triggers: [7001010, 7001011, 7001012]}, id: "enchanting_table"}', \
        '{data: {Triggers: [7001020, 7001021, 7001022]}, id: "fletching_table"}', \
        '{data: {tags: ["#minecraft:furnaces"]}, id: "furnace"}', \
        '{data: {Triggers: [7001040, 7001041, 7001042]}, id: "loom"}', \
        '{data: {Triggers:[7001030, 7001031, 7001032]}, id: "smithing_table"}', \
        '{data: {tags: ["#minecraft:furnaces"]}, id: "smoker"}', \
        '{data: {tags: ["#minecraft:campfires"]}, id: "soul_campfire"}']}

# Modify Storage (color_values)
data modify storage data_api:public delay set value {\
    commands: [\
        'function data_api:load/color_value {id: "absorption", type: "effect"}', \
        'function data_api:load/color_value {id: "amethyst", type: "trim"}', \
        'function data_api:load/color_value {id: "bad_luck", type: "effect"}', \
        'function data_api:load/color_value {id: "bad_omen", type: "effect"}', \
        'function data_api:load/color_value {id: "black", type: "dye"}', \
        'function data_api:load/color_value {id: "blindness",type: "effect"}', \
        'function data_api:load/color_value {id: "blue", type: "dye"}', \
        'function data_api:load/color_value {id: "brown", type: "dye"}', \
        'function data_api:load/color_value {id: "conduit_power", type: "effect"}', \
        'function data_api:load/color_value {id: "copper", type: "trim"}', \
        'function data_api:load/color_value {id: "cyan", type: "dye"}', \
        'function data_api:load/color_value {id: "darkness", type: "effect"}', \
        'function data_api:load/color_value {id: "diamond", type: "trim"}', \
        'function data_api:load/color_value {id: "dolphins_grace", type: "effect"}', \
        'function data_api:load/color_value {id: "emerald", type: "trim"}', \
        'function data_api:load/color_value {id: "fire_resistance", type: "effect"}', \
        'function data_api:load/color_value {id: "glowing", type: "effect"}', \
        'function data_api:load/color_value {id: "gold", type: "trim"}', \
        'function data_api:load/color_value {id: "gray", type: "dye"}', \
        'function data_api:load/color_value {id: "green", type: "dye"}', \
        'function data_api:load/color_value {id: "harming", type: "effect"}', \
        'function data_api:load/color_value {id: "haste", type: "effect"}', \
        'function data_api:load/color_value {id: "healing", type: "effect"}', \
        'function data_api:load/color_value {id: "health_boost", type: "effect"}', \
        'function data_api:load/color_value {id: "hero_of_the_village", type: "effect"}', \
        'function data_api:load/color_value {id: "hunger", type: "effect"}', \
        'function data_api:load/color_value {id: "infested", type: "effect"}', \
        'function data_api:load/color_value {id: "invisibility", type: "effect"}', \
        'function data_api:load/color_value {id: "iron", type: "trim"}', \
        'function data_api:load/color_value {id: "jump_boost", type: "effect"}', \
        'function data_api:load/color_value {id: "lapis", type: "trim"}', \
        'function data_api:load/color_value {id: "levitation", type: "effect"}', \
        'function data_api:load/color_value {id: "light_blue", type: "dye"}', \
        'function data_api:load/color_value {id: "light_gray", type: "dye"}', \
        'function data_api:load/color_value {id: "lime", type: "dye"}', \
        'function data_api:load/color_value {id: "luck", type: "effect"}', \
        'function data_api:load/color_value {id: "magenta", type: "dye"}', \
        'function data_api:load/color_value {id: "mining_fatigue", type: "effect"}', \
        'function data_api:load/color_value {id: "nausea", type: "effect"}', \
        'function data_api:load/color_value {id: "netherite", type: "trim"}', \
        'function data_api:load/color_value {id: "night_vision", type: "effect"}', \
        'function data_api:load/color_value {id: "oozing", type: "effect"}', \
        'function data_api:load/color_value {id: "orange", type: "dye"}', \
        'function data_api:load/color_value {id: "pink", type: "dye"}', \
        'function data_api:load/color_value {id: "poison", type: "effect"}', \
        'function data_api:load/color_value {id: "purple", type: "dye"}', \
        'function data_api:load/color_value {id: "quartz", type: "trim"}', \
        'function data_api:load/color_value {id: "raid_omen", type: "effect"}', \
        'function data_api:load/color_value {id: "red", type: "dye"}', \
        'function data_api:load/color_value {id: "redstone", type: "trim"}', \
        'function data_api:load/color_value {id: "regeneration", type: "effect"}', \
        'function data_api:load/color_value {id: "resin", type: "trim"}', \
        'function data_api:load/color_value {id: "resistance", type: "effect"}', \
        'function data_api:load/color_value {id: "saturation", type: "effect"}', \
        'function data_api:load/color_value {id: "slow_falling", type: "effect"}', \
        'function data_api:load/color_value {id: "slowness", type: "effect"}', \
        'function data_api:load/color_value {id: "strength", type: "effect"}', \
        'function data_api:load/color_value {id: "swiftness", type: "effect"}', \
        'function data_api:load/color_value {id: "text_aqua", type: "text"}', \
        'function data_api:load/color_value {id: "text_black", type: "text"}', \
        'function data_api:load/color_value {id: "text_blue", type: "text"}', \
        'function data_api:load/color_value {id: "text_dark_aqua", type: "text"}', \
        'function data_api:load/color_value {id: "text_dark_blue", type: "text"}', \
        'function data_api:load/color_value {id: "text_dark_gray", type: "text"}', \
        'function data_api:load/color_value {id: "text_dark_green", type: "text"}', \
        'function data_api:load/color_value {id: "text_dark_purple", type: "text"}', \
        'function data_api:load/color_value {id: "text_dark_red", type: "text"}', \
        'function data_api:load/color_value {id: "text_gold", type: "text"}', \
        'function data_api:load/color_value {id: "text_gray", type: "text"}', \
        'function data_api:load/color_value {id: "text_green", type: "text"}', \
        'function data_api:load/color_value {id: "text_light_purple", type: "text"}', \
        'function data_api:load/color_value {id: "text_red", type: "text"}', \
        'function data_api:load/color_value {id: "text_white", type: "text"}', \
        'function data_api:load/color_value {id: "text_yellow", type: "text"}', \
        'function data_api:load/color_value {id: "trial_omen", type: "effect"}', \
        'function data_api:load/color_value {id: "turtle_master", type: "effect"}', \
        'function data_api:load/color_value {id: "turtle_master_enhanced", type: "effect"}', \
        'function data_api:load/color_value {id: "uncraftable", type: "effect"}', \
        'function data_api:load/color_value {id: "water", type: "other_effect"}', \
        'function data_api:load/color_value {id: "water_breathing", type: "effect"}', \
        'function data_api:load/color_value {id: "weakness", type: "effect"}', \
        'function data_api:load/color_value {id: "weaving", type: "effect"}', \
        'function data_api:load/color_value {id: "white", type: "dye"}', \
        'function data_api:load/color_value {id: "wind_charged", type: "effect"}', \
        'function data_api:load/color_value {id: "wither", type: "effect"}', \
        'function data_api:load/color_value {id: "yellow", type: "dye"}']}

# Modify Storage (components)
function data_api:command/run_function/with_array {\
    function: "data_api:load/component", \
    inputs: [\
        '{id: "book", merge: {}, type: "boolean", value: "custom_data.book"}', \
        '{id: "compostable", merge: {range: {max: 100, min: 0}}, type: "int", value: "custom_data.compostable.value"}', \
        '{id: "craftable_on", merge: {}, type: "array", value: "custom_data.craftable_on.blocks"}', \
        '{id: "dye_randomly", merge: {mode: "modifier"}, type: "boolean", value: "data_api:function/dye_randomly"}', \
        '{id: "item_commands", merge: {}, type: "array", value: "custom_data.item_commands"}', \
        '{id: "prevent_fuel", merge: {}, type: "boolean", value: "custom_data.prevent_fuel"}']}

# Modify Storage (entities)
# data modify storage data_api:store entities set value [\   
#     {entity: {\
#             id: "minecraft:...", \
#             merge: {...}, \
#             model: <"..."|{components: {...}, data: {#CUSTOM_ENTITY_DATA}, id: "...", transform: [...], value: "#ITEM_MODEL"}>, 
#             nbt: {...}}, \
#         id: "test", \
#         pack: "genmode:data_api"}]

# Modify Storage (item_tags)
data modify storage data_api:store item_tags append value {\
    function: 'data_api:command/run_function/with_array {\
        function: "data_api:load/item_tag", \
        inputs: [\
            {value: "minecraft:amethyst_clusters"}, \
            {value: "minecraft:axes"}, \
            {value: "minecraft:azalea_flowers"}, \
            {value: "minecraft:banner_patterns"}, \
            {value: "minecraft:banners"}, \
            {value: "minecraft:bars"}, \
            {value: "minecraft:beds"}, \
            {value: "minecraft:boats"}, \
            {value: "minecraft:bookshelf_books"}, \
            {value: "minecraft:bundles"}, \
            {value: "minecraft:buttons"}, \
            {value: "minecraft:candles"}, \
            {value: "minecraft:chains"}, \
            {value: "minecraft:cherry_flowers"}, \
            {value: "minecraft:copper_lanterns"}, \
            {value: "minecraft:coral_blocks"}, \
            {value: "minecraft:coral_fans"}, \
            {value: "minecraft:coral_plants"}, \
            {value: "minecraft:corals"}, \
            {value: "minecraft:chest_armor"}, \
            {value: "minecraft:chests"}, \
            {value: "minecraft:command_blocks"}, \
            {value: "minecraft:copper_bars"}, \
            {value: "minecraft:copper_chains"}, \
            {value: "minecraft:copper_chests"}, \
            {value: "minecraft:copper_golem_statues"}, \
            {value: "minecraft:dandelions"}, \
            {value: "minecraft:dead_coral_blocks"}, \
            {value: "minecraft:dead_coral_fans"}, \
            {value: "minecraft:dead_coral_plants"}, \
            {value: "minecraft:dead_corals"}, \
            {value: "minecraft:doors"}, \
            {value: "minecraft:dyes"}, \
            {value: "minecraft:eggs"}, \
            {value: "minecraft:enchantable"}, \
            {value: "minecraft:eyeblossoms"}, \
            {value: "minecraft:ferns"}, \
            {value: "minecraft:fish_buckets"}, \
            {value: "minecraft:fishes"}, \
            {value: "minecraft:flowers"}, \
            {value: "minecraft:foot_armor"}, \
            {value: "minecraft:froglights"}, \
            {value: "minecraft:glass"}, \
            {value: "minecraft:glass_crafting_materials"}, \
            {value: "minecraft:glass_panes"}, \
            {value: "minecraft:grasses"}, \
            {value: "minecraft:hanging_signs"}, \
            {value: "minecraft:has_dyed_color"}, \
            {value: "minecraft:head_armor"}, \
            {value: "minecraft:heads"}, \
            {value: "minecraft:hoes"}, \
            {value: "minecraft:horse_armor"}, \
            {value: "minecraft:ingots"}, \
            {value: "minecraft:ink_sacs"}, \
            {value: "minecraft:lanterns"}, \
            {value: "minecraft:leaves"}, \
            {value: "minecraft:leg_armor"}, \
            {value: "minecraft:lightning_rods"}, \
            {value: "minecraft:logs"}, \
            {value: "minecraft:minecarts"}, \
            {value: "minecraft:mushroom_blocks"}, \
            {value: "minecraft:mushrooms"}, \
            {value: "minecraft:music_discs"}, \
            {value: "minecraft:nautilus_armor"}, \
            {value: "minecraft:nuggets"}, \
            {value: "minecraft:ores"}, \
            {value: "minecraft:planks"}, \
            {value: "minecraft:pickaxes"}, \
            {value: "minecraft:potions"}, \
            {value: "minecraft:pumpkins"}, \
            {value: "minecraft:pottery_sherds"}, \
            {value: "minecraft:produce"}, \
            {value: "minecraft:raw_ore_blocks"}, \
            {value: "minecraft:raw_ores"}, \
            {value: "minecraft:roots"}, \
            {value: "minecraft:saplings"}, \
            {value: "minecraft:seeds"}, \
            {value: "minecraft:shelves"}, \
            {value: "minecraft:shovels"}, \
            {value: "minecraft:shulker_boxes"}, \
            {value: "minecraft:signs"}, \
            {value: "minecraft:small_flowers"}, \
            {value: "minecraft:soul_fire_base_blocks"}, \
            {value: "minecraft:spears"}, \
            {value: "minecraft:stone_crafting_materials"}, \
            {value: "minecraft:stone_tool_materials"}, \
            {value: "minecraft:swords"}, \
            {value: "minecraft:tall_flowers"}, \
            {value: "minecraft:torches"}, \
            {value: "minecraft:trapdoors"}, \
            {value: "minecraft:trim_materials"}, \
            {value: "minecraft:trim_templates"}, \
            {value: "minecraft:wooden_trapdoors"}, \
            {value: "minecraft:wool"}]}', \
    pack: "mojang:minecraft"}

# Modify Data (items)
#data modify storage NAMESPACE:store items set value [{id: "...", item: {components: {id: "...", book: true, compostable: {...}, craftable_on: {blocks: ["..."]}, item_commands: [{...}], inv_drop: true, prevent_fuel: true, smelt_data: {...}, tags: [...]}, id: "..."}}]
data modify storage data_api:store items set value [\
    {id: "developer_food", \
        item: {\
            components: {\
                "minecraft:custom_data": {\
                    compostable: {chance: 100}, \
                    craftable_on: {\
                        blocks: [\
                            "minecraft:anvil", \
                            "minecraft:enchanting_table", \
                            "minecraft:fletching_table", \
                            "minecraft:loom", \
                            "minecraft:smithing_table"]}, \
                    id: "data_api:developer_food", \
                    pack: "genmode:data_api"}, \
                "minecraft:enchantment_glint_override": true, \
                "minecraft:food": {nutrition: 2147483627, saturation: 2147483647}, \
                "minecraft:item_name": {fallback: "Developer Food", translate: "item.data_api.developer_food"}, \
                "minecraft:lore": [{color: "green", fallback: "Data API", translate: "pack.data_api"}], \
                "minecraft:max_stack_size": 99, \
                "minecraft:rarity": epic}, \
            id: "minecraft:golden_carrot"}}, \
    {id: "developer_tool", \
        item: {\
            components: {\
                "minecraft:custom_data": {\
                    book: true, \
                    id: "data_api:developer_tool", \
                    item_commands: [\
                        {run_command: "kill", on_target: true, trigger: "hurt_entity"}, \
                        {sound: {pitch: "0.1", sound_id: "minecrafT:entity.item_frame.rotate_item", target: "@s"}, swap: [{id: "minecraft:netherite_pickaxe"}, {id: "minecraft:netherite_shovel"}, {id: "minecraft:netherite_hoe"}, {id: "minecraft:netherite_axe"}], trigger: "using_item"}], \
                    pack: "genmode:data_api"}, \
                "minecraft:enchantment_glint_override": true, \
                "minecraft:item_name": {fallback: "Developer Tool", translate: "item.data_api.developer_tool"}, \
                "minecraft:lore": [{color: "green", fallback: "Data API", translate: "pack.data_api"}], \
                "minecraft:max_damage": 1000000, \
                "minecraft:rarity": epic}, \
            id: "minecraft:netherite_pickaxe"}}, \
    {id: "player_locator", \
        item: {\
            components: {\
                "minecraft:custom_data": {\
                    id: "data_api:player_locator", \
                    item_commands: [{trigger: "using_item", run_command: "execute as @n[tag=private.data_api.target] run function data_api:item/player_locator with entity @s Item.components.minecraft:profile"}], \
                    pack: "genmode:data_api"}, \
                "minecraft:item_name": {fallback: "Player Locator", translate: "item.data_api.player_locator"}, \
                "minecraft:lore": [{color: "green", fallback: "Data API", translate: "item.data_api.developer_food"}], \
                "minecraft:max_stack_size": 1, \
                "minecraft:rarity": "epic", \
                "minecraft:tooltip_display": {hidden_components: ["minecraft:profile"]}}, \
            id: "minecraft:compass"}}]

# Modify Storage (trades)
#data modify storage data_api:store villager_level_up append value {function: "...", pack: "genmode:data_api"}

# Close
function data_api:load/schedule