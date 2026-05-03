#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data remove storage data_api:private convert.components.query.pass

# Prepare Data
$data modify storage data_api:private convert.components.query.value set from storage data_api:private convert.components.query.values[{key: '$(input)'}].value
$function data_api:command/macro/_ {command: 'data modify storage data_api:private convert.components.query.value set from storage data_api:private convert.components.query.values[{key: $(input)}].value'}

# Check Data
$execute if data storage data_api:private convert.components.query.values[{key: '$(input)'}] run data modify storage data_api:private convert.components.query.pass set value 1
$function data_api:command/macro/_ {command: 'execute if data storage data_api:private convert.components.query.values[{key: $(input)}] run data modify storage data_api:private convert.components.query.pass set value 1'}
execute if data storage data_api:private convert.components.query{values: false} run data modify storage data_api:private convert.components.query.pass set value 1

# Check Type
$execute if data storage data_api:private convert.components.query{pass: 1} \
    if data storage data_api:private convert.components.query{check: ["$(type)"]} \
    run data modify storage data_api:private convert.components.query.pass set value 2

# Restrict Input
execute if data storage data_api:private convert.components.query{mode: "dynamic"} \
    if data storage data_api:private convert.components.query{type: "int"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private convert.components.fallback.int set value {nbt: "convert.components.query.input", target: "data_api:private", type: "storage"}', \
            'data modify storage data_api:private convert.components.fallback.int.range set from storage data_api:private convert.components.query.range', \
            'execute if data storage data_api:private convert.components.query.range run function data_api:command/modify_data/number/restrict with storage data_api:private convert.components.fallback.int']}

# Function
execute if data storage data_api:private convert.components.query{pass: 2} run function data_api:command/modify_data/convert/components_modify with storage data_api:private convert.components.query