#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data remove storage data_api:private calculate.modify.operation

# Prepare Data
data modify storage data_api:private calculate.operations set value [\
     {loop: true, symbol: " + ", values: ["add", "1", "1b", "+"]}, \
     {loop: true, symbol: " - ", values: ["subtract", "2", "2b", "-", "sub", "remove"]}, \
     {loop: true, symbol: " × ", values: ["multiply", "3", "3b", "*", "×", "x", "multi"]}, \
     {loop: true, symbol: " ÷ ", values: ["divide", "4", "4b", "/", "÷", "div"]}, \
     {symbol: "²", values: ["square", "5", "5b", "^", "^2", "²", "sq"]}, \
     {symbol: "√", values: ["square_root", "6", "6b", "√", "sqrt"]}, \
     {values: ["range", "7", "7b"]}, \
     {values: ["mean", "8", "8b", "avg", "average"]}, \
     {values: ["median", "9", "9b"]}, \
     {values: ["mode", "10", "10b"]}]

# Modify Data
$data modify storage data_api:private calculate.modify.operation set from storage data_api:private calculate.operations[{values: ["$(operation)"]}].values[0]
execute unless data storage data_api:private calculate.modify.operation run data modify storage data_api:private calculate.modify.operation set value "add"

# Close
$data modify storage data_api:private calculate.loop set from storage data_api:private calculate.operations[{values: ["$(operation)"]}].loop
execute if data storage data_api:private calculate.modify{operation: "add"} run data modify storage data_api:private calculate.loop set value true
execute if data storage data_api:private calculate{loop: true} unless data storage data_api:private calculate.merge.list[1] run data modify storage data_api:private calculate.merge.list append value 0