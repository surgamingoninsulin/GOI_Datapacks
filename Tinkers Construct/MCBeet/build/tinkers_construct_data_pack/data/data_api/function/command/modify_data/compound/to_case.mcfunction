#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage data_api:private compound_to_case.value set from $(type) $(target) $(nbt)

# Return Type
execute if data storage data_api:private compound_to_case.value{} run data modify storage data_api:private compound_to_case.return set value ["compound"]

# Function
$execute if data storage data_api:private compound_to_case{return: ["compound"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/compound/to_string {nbt: "compound_to_case.value", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/string/to_case {case: "$(case)", nbt: "compound_to_case.value", target: "data_api:private", type: "storage"}', \
            'function data_api:command/modify_data/string/unpack {nbt: "compound_to_case.value", target: "data_api:private", type: "storage"}']}

# Output Data
$execute if data storage data_api:private compound_to_case{return: ["compound"]} run data modify $(type) $(target) $(nbt) set from storage data_api:private compound_to_case.value

# Close
data remove storage data_api:private compound_to_case