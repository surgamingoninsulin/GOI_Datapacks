#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
$data modify storage data_api:private dye_item set value {\
    base: {return: "rgb"}, \
    export: {to: $(base)}, \
    import: {\
        from: $(base), \
        to: {\
            nbt: "dye_item.export.from", \
            target: "data_api:private", \
            type: "storage"}}, \
    inputs: $(inputs), \
    mode: "data"}

# Check Base
execute if data storage data_api:private dye_item.export.to{} run data modify storage data_api:private dye_item.pass set value 1

# Import Base
execute if data storage data_api:private dye_item{pass: 1} run function data_api:command/modify_data/import with storage data_api:private dye_item.import

# Prepare Data (base)
execute if data storage data_api:private dye_item{pass: 1} \
    run function data_api:command/run_command/as_ternary {\
        condition: 'data storage data_api:private dye_item.export.from.id', \
        if: [\
            'data modify storage data_api:private dye_item.base.color set from storage data_api:private dye_item.export.from.components."minecraft:dyed_color"', \
            'data modify storage data_api:private dye_item.mode set value "item"', \
            'data modify storage data_api:private dye_item.pass set value 2'], \
        unless: [\
            'data modify storage data_api:private dye_item.base.color set from storage data_api:private dye_item.export.from', \
            'data modify storage data_api:private dye_item.pass set value 2']}
execute if data storage data_api:private dye_item{pass: 2} \
    unless data storage data_api:private dye_item.base.color \
    run data modify storage data_api:private dye_item.pass set value 3

# Convert Base
execute if data storage data_api:private dye_item{pass: 2} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/modify_data/import {from: {nbt: "dye_item.base", storage: "data_api:private"}, to: {nbt: "dye_item.base", storage: "data_api:private"}}', \
            'data modify storage data_api:private dye_item.return set from storage data_api:private dye_item.base', \
            'function data_api:command/modify_data/return {nbt: "dye_item.return", target: "data_api:private", type: "storage"}']}
execute if data storage data_api:private dye_item{return: ["color"]} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'data modify storage data_api:private dye_item.output.b append from storage data_api:private dye_item.base.b', \
            'data modify storage data_api:private dye_item.output.g append from storage data_api:private dye_item.base.g', \
            'data modify storage data_api:private dye_item.output.r append from storage data_api:private dye_item.base.r', \
            'data modify storage data_api:private dye_item.pass set value 3']}

# Add Inputs to Output
execute if data storage data_api:private dye_item{pass: 3} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private dye_item.inputs[0] run function data_api:command/dye_item_loop', \
            'execute if data storage data_api:private dye_item.output.r[0] run data modify storage data_api:private dye_item.pass set value 4', \
            'execute unless data storage data_api:private dye_item.output.g[0] run data modify storage data_api:private dye_item.pass set value false', \
            'execute unless data storage data_api:private dye_item.output.b[0] run data modify storage data_api:private dye_item.pass set value false']}

# Calculate Value
execute if data storage data_api:private dye_item{pass: 4} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'function data_api:command/calculate {args: {inputs: {nbt: "dye_item.output.r", storage: "data_api:private"}, operation: "mean", output: {nbt: "dye_item.output.r", storage: "data_api:private"}}}', \
            'function data_api:command/calculate {args: {inputs: {nbt: "dye_item.output.g", storage: "data_api:private"}, operation: "mean", output: {nbt: "dye_item.output.g", storage: "data_api:private"}}}', \
            'function data_api:command/calculate {args: {inputs: {nbt: "dye_item.output.b", storage: "data_api:private"}, operation: "mean", output: {nbt: "dye_item.output.b", storage: "data_api:private"}}}', \
            'function data_api:command/modify_data/color/rgb_to_dec {nbt: "dye_item.output", target: "data_api:private", type: "storage"}']}

# Export Data
execute if data storage data_api:private dye_item{pass: 4} \
    run function data_api:command/run_command/from_array {\
        commands: [\
            'execute if data storage data_api:private dye_item{mode: "data"} run data modify storage data_api:private dye_item.export.from set from storage data_api:private dye_item.output', \
            'execute if data storage data_api:private dye_item{mode: "item"} run data modify storage data_api:private dye_item.export.from.components."minecraft:dyed_color" set from storage data_api:private dye_item.output', \
            'function data_api:command/modify_data/export with storage data_api:private dye_item.export']}

# Close
data remove storage data_api:private dye_item