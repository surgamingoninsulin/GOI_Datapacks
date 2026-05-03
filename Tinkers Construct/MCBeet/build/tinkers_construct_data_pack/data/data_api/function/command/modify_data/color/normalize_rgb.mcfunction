#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private normalize_rgb set value {\
    output: {\
        b: false, \
        g: false, \
        r: false}}
$data modify storage data_api:private normalize_rgb.input set from $(type) $(target) $(nbt)

# Prepare Data
execute if data storage data_api:private normalize_rgb.input{} \
    run function data_api:command/modify_data/compound/to_case {\
        case: "lower", \
        nbt: "normalize_rgb.input", \
        target: "data_api:private", \
        type: "storage"}

# Get Colors (blue)
data modify storage data_api:private normalize_rgb.output.b set from storage data_api:private normalize_rgb.input[2]
data modify storage data_api:private normalize_rgb.output.b set from storage data_api:private normalize_rgb.input.b
data modify storage data_api:private normalize_rgb.output.b set from storage data_api:private normalize_rgb.input.blue
# Get Colors (green)
data modify storage data_api:private normalize_rgb.output.g set from storage data_api:private normalize_rgb.input[1]
data modify storage data_api:private normalize_rgb.output.g set from storage data_api:private normalize_rgb.input.g
data modify storage data_api:private normalize_rgb.output.g set from storage data_api:private normalize_rgb.input.green
# Get Colors (red)
data modify storage data_api:private normalize_rgb.output.r set from storage data_api:private normalize_rgb.input[0]
data modify storage data_api:private normalize_rgb.output.r set from storage data_api:private normalize_rgb.input.r
data modify storage data_api:private normalize_rgb.output.r set from storage data_api:private normalize_rgb.input.red

# Modify Data
execute store result storage data_api:private normalize_rgb.output.b int 1 run data get storage data_api:private normalize_rgb.output.b
execute store result storage data_api:private normalize_rgb.output.g int 1 run data get storage data_api:private normalize_rgb.output.g
execute store result storage data_api:private normalize_rgb.output.r int 1 run data get storage data_api:private normalize_rgb.output.r

# Function
function data_api:command/modify_data/number/remainder {nbt: "normalize_rgb.output.b", target: "data_api:private", type: "storage", value: 256}
function data_api:command/modify_data/number/remainder {nbt: "normalize_rgb.output.g", target: "data_api:private", type: "storage", value: 256}
function data_api:command/modify_data/number/remainder {nbt: "normalize_rgb.output.r", target: "data_api:private", type: "storage", value: 256}

# Output Data
$data modify $(type) $(target) $(nbt) set from storage data_api:private normalize_rgb.output

# Close
data remove storage data_api:private normalize_rgb