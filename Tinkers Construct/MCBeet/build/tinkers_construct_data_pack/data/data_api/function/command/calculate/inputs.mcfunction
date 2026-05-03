#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
data modify storage data_api:private calculate.input set from storage data_api:private calculate.modify.inputs[0]

# Prepare Data
execute if data storage data_api:private calculate.input.nbt run data modify storage data_api:private calculate.input.ping set value true
execute if data storage data_api:private calculate.input{} \
     run function data_api:command/modify_data/import {\
          from: {\
               nbt: "calculate.input", \
               target: "data_api:private", \
               type: "storage"}, \
          to: {\
               nbt: "calculate.input", \
               target: "data_api:private", \
               type: "storage"}}
execute if data storage data_api:private calculate.input{ping: true} run data modify storage data_api:private calculate.input set value 0
execute store result storage data_api:private calculate.input int 1 run data get storage data_api:private calculate.input

# Output Data
data modify storage data_api:private calculate.merge.list append from storage data_api:private calculate.input

# Close
data remove storage data_api:private calculate.modify.inputs[0]
execute if data storage data_api:private calculate.modify.inputs[0] run function data_api:command/calculate/inputs