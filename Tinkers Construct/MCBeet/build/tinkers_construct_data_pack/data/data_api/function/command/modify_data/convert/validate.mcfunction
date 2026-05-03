#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Initialize
data modify storage data_api:private convert.return_types set value [\
    {values: ["array", "list"]}, \
    {values: ["boolean", "bool"]}, \
    {values: ["byte", "B", "b"]}, \
    {values: ["compound"]}, \
    {values: ["double", "D", "d"]}, \
    {values: ["float", "F", "f"]}, \
    {values: ["int", "I", "i", "interger", "num", "number"]}, \
    {values: ["item"]}, \
    {values: ["long", "L", "l"]}, \
    {values: ["short", "S", "s"]}, \
    {values: ["string", "st"]}]

# Modify Data
$data modify storage data_api:private convert.return set from storage data_api:private convert.return_types[{values: ["$(return)"]}].values[0]

# Close
$execute unless data storage data_api:private convert.return_types[{values: ["$(return)"]}] run data modify storage data_api:private convert.return set value "dynamic"