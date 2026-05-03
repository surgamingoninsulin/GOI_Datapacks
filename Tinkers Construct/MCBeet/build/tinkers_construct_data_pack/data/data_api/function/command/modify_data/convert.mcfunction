#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.convert dummy
$data modify storage data_api:private convert.return set value '$(return)'
$data modify storage data_api:private convert.input set from $(type) $(target) $(nbt)

# Modify Data
function data_api:command/modify_data/convert/validate with storage data_api:private convert
function data_api:command/modify_data/convert/main with storage data_api:private convert

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private convert.input

# Close
scoreboard objectives remove private.data_api.convert
data remove storage data_api:private convert