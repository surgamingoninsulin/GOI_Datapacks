#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
function data_api:command/modify_data/array/to_string {nbt: "trim.path[0].nbt", target: "data_api:private", type: "storage"}

# Function
function data_api:command/modify_data/trim/macro with storage data_api:private trim.path[0]

# Clear
data remove storage data_api:private trim.path[0]
execute if data storage data_api:private trim.path[0] run function data_api:command/modify_data/trim/loop