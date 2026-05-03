#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage global:private summon.model set value {\
    id: "minecraft:item_display", \
    item: {\
        components: {\
            "minecraft:custom_data": {\
                custom_entity_data: {animate: true}}}, \
        id: "minecraft:barrier"}}

# Return Type
data modify storage global:private summon.return set from storage global:private summon.output.model
function data_api:command/modify_data/return/return_string {\
    nbt: "summon.return", \
    target: "global:private", \
    type: "storage"}
execute if data storage global:private summon.return{} run data modify storage global:private summon.return set value ["compound"]

# Set Model
execute if data storage global:private summon{return: ["string"]} \
    run data modify storage global:private summon.model.item.components."minecraft:item_model" set from storage global:private summon.output.model

# Modify Data
execute if data storage global:private summon.output.model.components run data modify storage global:private summon.model.item.components merge from storage global:private summon.output.model.components
execute if data storage global:private summon.output.model.count run data modify storage global:private summon.model.item.count set from storage global:private summon.output.model.count
execute if data storage global:private summon.output.model.data run data modify storage global:private summon.model.item.components."minecraft:custom_data".custom_entity_data merge from storage global:private summon.output.model.data
execute if data storage global:private summon.output.model.id run data modify storage global:private summon.model.item.id set from storage global:private summon.output.model.id
execute if data storage global:private summon.output.model.nbt run data modify storage global:private summon.model merge from storage global:private summon.output.model.nbt

# Set Invisibility
data modify storage global:private summon.output.nbt.active_effects append value {\
    amplifier: 0, \
    duration: -1, \
    id: "minecraft:invisibility", \
    show_particles: false}

# Output Data
data modify storage global:private summon.output.nbt.Passengers append from storage global:private summon.model