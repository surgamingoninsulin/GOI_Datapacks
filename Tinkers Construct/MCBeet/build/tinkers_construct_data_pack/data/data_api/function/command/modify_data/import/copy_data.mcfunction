#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private import.from set from $(type) $(target) $(nbt)

# Modify Data
$execute if data $(type) $(target) $(nbt).nbt \
    run function data_api:command/set_target_selectors {\
        nbt: "import.from", \
        target: "data_api:private", \
        type: "storage"}

# Close
$execute if data $(type) $(target) $(nbt).nbt run function data_api:command/modify_data/import/copy_data with storage data_api:private import.from