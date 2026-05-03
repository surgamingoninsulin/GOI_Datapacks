#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage global:private merge_nbt set value {value: $(value)}
$data modify storage global:private merge_nbt.input set from $(type) $(target) $(nbt)

# Function (nbt_variables)
$execute unless data storage global:private merge_nbt.value{action: "null"} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage global:private merge_nbt.value.active_effects run function data_api:command/summon/nbt_macro {action: "$(action)", name: "active_effects"}', \
            'execute if data storage global:private merge_nbt.value.attributes run function data_api:command/summon/nbt_macro {action: "$(action)", name: "attributes"}', \
            'execute if data storage global:private merge_nbt.value.Gossips run function data_api:command/summon/nbt_macro {action: "$(action)", name: "Gossips"}', \
            'execute if data storage global:private merge_nbt.value.Passengers run function data_api:command/summon/nbt_macro {action: "$(action)", name: "Passengers"}', \
            'execute if data storage global:private merge_nbt.value.Tags run function data_api:command/summon/nbt_macro {action: "$(action)", name: "Tags"}']}

# Output Data
$data modify $(type) $(target) $(nbt) merge from storage global:private merge_nbt.value

# Close
data remove storage global:private merge_nbt