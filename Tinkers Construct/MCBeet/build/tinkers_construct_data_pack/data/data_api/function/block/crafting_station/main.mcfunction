#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
execute positioned ~ ~-0.5 ~ run kill @e[type=minecraft:interaction, tag=entity.data_api.interaction, distance=..0.002]

# Summon
$execute if entity @p[tag=raycast.user, nbt={SelectedItem: {components: {"minecraft:custom_data": {craftable_on: {blocks: ["$(id)"]}}}}}] \
    run summon interaction ~ ~-0.5 ~ {\
        height: 1.001f, \
        Tags: ["entity.data_api.interaction", "interact.minecraft.crafting_station"], \
        width: 0.999f}