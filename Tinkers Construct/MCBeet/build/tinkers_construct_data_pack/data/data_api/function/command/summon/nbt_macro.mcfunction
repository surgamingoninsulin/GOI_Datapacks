#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
$data modify storage global:private merge_nbt.macro set value {\
    action: "$(action)", \
    nbt: "merge_nbt.input.$(name)", \
    target: "global:private", \
    type: "storage"}

# Modify Data
$data modify storage global:private merge_nbt.macro.value set from storage global:private merge_nbt.value.$(name)

# Output Data
$execute if data storage global:private merge_nbt.input.$(name) \
    if data storage global:private merge_nbt.value.$(name) \
    run function data_api:command/modify_data/array/merge with storage global:private merge_nbt.macro

# Close
$data modify storage global:private merge_nbt.value.$(name) set from storage global:private merge_nbt.input.$(name)