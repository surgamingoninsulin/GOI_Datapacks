#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# If Tags
execute as @a[tag=schedule.data_api.has_book, tag=!schedule.data_api.taken_book] at @s \
    run function data_api:command/raycast/on_block {\
        command: "function data_api:item/tags/book/rotation", \
        distance: 6}

# Close
tag @a remove schedule.data_api.has_book
tag @a remove schedule.data_api.taken_book