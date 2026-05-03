#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancement
execute as @s[advancements={data_api:player_hurt_entity/custom_data={hurt_entity=true}}] run function data_api:item/tags/item_commands/on_hands {trigger: "hurt_entity"}

# Close
advancement revoke @s only data_api:player_hurt_entity/custom_data