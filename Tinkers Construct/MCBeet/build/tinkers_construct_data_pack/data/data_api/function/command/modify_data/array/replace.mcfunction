#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private replace.array set from $(type) $(target) $(nbt)

# Prepare Data
$function data_api:command/macro/_ {command: "data modify storage data_api:private replace.value set value '$(value)'"}
$function data_api:command/macro/_ {command: 'data modify storage data_api:private replace.value set value "$(value)"'}
$function data_api:command/macro/_ {command: 'data modify storage data_api:private replace.value set value $(value)'}

# Modify Data
$data remove storage data_api:private replace.array[$(index)]
$data modify storage data_api:private replace.array insert $(index) from storage data_api:private replace.value

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private replace.array

# Close
data remove storage data_api:private replace