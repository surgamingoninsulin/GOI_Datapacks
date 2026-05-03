#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
# execute as @s[tag=!private.data_api.init] \
#    run summon minecraft:pig ~ ~ ~ {\
#        active_effects: [{id: "minecraft:invisibility", amplifier: false, duration: -1, show_particles: false}], \
#        CustomName: {...}, \
#        DeathLootTable: "...", \
#        Tags: ["private.data_api.init"]}


# Custom Model
# execute unless entity @e[type=#minecraft:display_entities, tag=private.data_api.init] \
#     run summon minecraft:item_display ~ ~ ~ {\
#         item: {\
#             id: "...", \
#             components: {\
#                 "minecraft:custom_data": {\
#                     custom_entity_data: {\
#                         animate: true, \
#                         bucket: {...}, \
#                         original_name: {...}, \
#                         track: ["color", "state", "variant", "type"]}}, \
#                 "minecraft:item_model": "..."}}, \
#         Tags: ["data.entity", "private.data_api.init"], \
#         transformation: {\
#            left_rotation: [0f,0f,0f,1f], \
#            right_rotation: [0f,0f,0f,1f], \
#            scale: [1f,1f,1f], \
#            translation: [0f,0f,0f]}}

# Close
# tellraw @s[type=minecraft:player] {\
#    color: "light_purple", \
#    translate: "commands.summon.success", \
#    with: [{selector: "@n[type=!#minecraft:display_entities, tag=private.data_api.init]"}]}
# ride @n[type=#minecraft:display_entities, tag=private.data_api.init] \
#    mount @n[type=!#minecraft:display_entities, tag=private.data_api.init]
# tag @e remove private.data_api.init