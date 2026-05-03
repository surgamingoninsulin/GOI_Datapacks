#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Advancement
execute as @s[advancements={data_api:any_block_use/book={custom_book=true}}] run tag @s add schedule.data_api.has_book
execute as @s[advancements={data_api:any_block_use/book={taken_book=true}}] run tag @s add schedule.data_api.taken_book
execute as @s[advancements={data_api:any_block_use/book={taken_custom_book=true}}] run tag @s add schedule.data_api.taken_book

# Close
schedule function data_api:item/tags/book/schedule 2t replace
advancement revoke @s only data_api:any_block_use/book