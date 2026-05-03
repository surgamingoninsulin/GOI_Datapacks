#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancement
execute as @s[advancements={data_api:consume_item/item_commands={consumed_item=true}}] run function data_api:item/tags/item_commands/on_hands {trigger: "consumed_item"}

# Close
advancement revoke @s only data_api:consume_item/item_commands