#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private convert.check set from storage data_api:private convert.input
function data_api:command/modify_data/return {\
    nbt: "convert.check", \
    target: "data_api:private", \
    type: "storage"}

# Prepare Data
execute if data storage data_api:private convert{check: ["compound"]} store result storage data_api:private convert.count int 1 run data get storage data_api:private convert.input 
$function data_api:command/macro/_ {command: "execute store result storage data_api:private convert.output $(return) 1 if data storage data_api:private convert.input"}

# Modify Item
execute if data storage data_api:private convert{return: "item"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private convert{check: ["compound"]} if data storage data_api:private convert.input.id run function data_api:command/modify_data/convert/item with storage data_api:private convert', \
            'execute if data storage data_api:private convert{check: ["string"]} run function data_api:command/modify_data/convert/item with storage data_api:private convert']}

# Modify Standard
execute if data storage data_api:private convert{return: "array"} unless data storage data_api:private convert{check: ["array"]} run function data_api:command/modify_data/convert/array
execute if data storage data_api:private convert{return: "boolean"} run function data_api:command/modify_data/convert/boolean
execute if data storage data_api:private convert{return: "compound"} unless data storage data_api:private convert{check: ["compound"]} run function data_api:command/modify_data/convert/compound with storage data_api:private convert
execute if data storage data_api:private convert{return: "string"} unless data storage data_api:private convert{check: ["string"]} run function data_api:command/modify_data/convert/string

# Output Data
execute unless data storage data_api:private convert.output run data modify storage data_api:private convert.output set from storage data_api:temp convert.input

# Close
data modify storage data_api:private convert.input set from storage data_api:private convert.output