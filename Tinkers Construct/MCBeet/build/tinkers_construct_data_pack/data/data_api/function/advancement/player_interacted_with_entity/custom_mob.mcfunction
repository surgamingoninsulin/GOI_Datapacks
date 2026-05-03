#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancements
execute as @s[advancements={data_api:player_interacted_with_entity/custom_mob={dyes=true}}] as @e[\
        type=#minecraft:display_entities, \
        nbt={item: {components: {"minecraft:custom_data": {custom_entity_data: {track: ["color"]}}}}}, \
        distance=..6] \
    run function data_api:entity/custom_mob/dye
execute as @s[advancements={data_api:player_interacted_with_entity/custom_mob={name_tag=true}}] as @e[\
        type=#minecraft:display_entities, \
        nbt={item: {components: {"minecraft:custom_data": {custom_entity_data: {}}}}}] \
    run function data_api:entity/custom_mob/name
execute as @s[advancements={data_api:player_interacted_with_entity/custom_mob={water_bucket=true}}] run function data_api:entity/custom_mob/bucket

# Close
advancement revoke @s only data_api:player_interacted_with_entity/custom_mob