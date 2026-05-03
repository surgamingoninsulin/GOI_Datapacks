#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancement
execute as @s[advancements={data_api:inventory_changed/custom_data={crafting_output=true}}] run schedule function data_api:item/tags/crafting_output/schedule 1t append
execute as @s[advancements={data_api:inventory_changed/custom_data={equipped_item=true}}] run function data_api:item/tags/item_commands/on_storage with entity @s {}
execute as @s[advancements={data_api:inventory_changed/custom_data={fish_bucket=true}}] run schedule function data_api:entity/custom_mob/bucket_schedule 2t append
execute as @s[advancements={data_api:inventory_changed/custom_data={using_item=true}}] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            "schedule function data_api:advancement/inventory_changed/schedule_using_item 3t replace", \
            "tag @s add advancement.data_api.inv_using_item"]}

# Close
advancement revoke @s only data_api:inventory_changed/custom_data