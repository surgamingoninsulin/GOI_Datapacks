#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
scoreboard objectives add private.data_api.trim dummy
$data modify storage data_api:private trim set value {\
    nbt: '$(nbt)', \
    target: '$(target)', \
    type: '$(type)'}
$function data_api:command/macro/_ {command: 'data modify storage data_api:private trim.nbt set value $(nbt)'}

# Prepare Data
execute if data storage data_api:private trim.nbt[0] \
    run function data_api:command/modify_data/array/reverse_order {\
        nbt: "trim.nbt", \
        target: "data_api:private", \
        type: "storage"}
execute unless data storage data_api:private trim.nbt[0] run data modify storage data_api:private trim.remove set from storage data_api:private trim.nbt
execute if data storage data_api:private trim.nbt[0] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private trim.remove set from storage data_api:private trim.nbt[0]', \
            'data remove storage data_api:private trim.nbt[0]', \
            'function data_api:command/modify_data/trim/set_path']}

# Set paths
data modify storage data_api:private trim.query set value {nbt: "{}."}
data modify storage data_api:private trim.query.remove set from storage data_api:private trim.remove
data modify storage data_api:private trim.path append from storage data_api:private trim.query

# Function
execute if data storage data_api:private trim.path[0] \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private trim.path[].target set from storage data_api:private trim.target', \
            'data modify storage data_api:private trim.path[].type set from storage data_api:private trim.type', \
            'function data_api:command/modify_data/trim/loop']}

# Close
scoreboard objectives remove private.data_api.trim
data remove storage data_api:private trim