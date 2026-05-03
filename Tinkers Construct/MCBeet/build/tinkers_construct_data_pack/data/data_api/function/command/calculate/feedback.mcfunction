#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
execute store result score *check private.data_api.calculate run data get storage data_api:private calculate.list[0]

# Prepare Data
data modify storage data_api:private calculate.feedback append string storage data_api:private calculate.list[0]
execute if data storage data_api:private calculate.list[1] run data modify storage data_api:private calculate.feedback append value ", "

# Close
data remove storage data_api:private calculate.list[0]
execute if data storage data_api:private calculate.list[0] run function data_api:command/calculate/feedback