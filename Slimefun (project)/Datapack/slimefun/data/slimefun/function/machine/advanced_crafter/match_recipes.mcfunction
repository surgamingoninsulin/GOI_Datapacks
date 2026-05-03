scoreboard players set #sf.match sf.state 0

# 101 reinforced_alloy_ingot: iron_ingot + redstone + flint
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:iron_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:redstone",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:flint",count:1b}}] run scoreboard players set #sf.match sf.state 101

# 102 steel_plate: iron_ingot + coal + smooth_stone
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:iron_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:coal",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:smooth_stone",count:1b}}] run scoreboard players set #sf.match sf.state 102

# 103 basic_circuit_board: paper + redstone + copper_ingot
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:paper",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:redstone",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:copper_ingot",count:1b}}] run scoreboard players set #sf.match sf.state 103

# 104 bronze_plate: copper_ingot + gold_nugget + smooth_stone
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:copper_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:gold_nugget",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:smooth_stone",count:1b}}] run scoreboard players set #sf.match sf.state 104

# 105 carbon_chunk: coal + flint + quartz
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:coal",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:flint",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:quartz",count:1b}}] run scoreboard players set #sf.match sf.state 105

# 106 machine_core: iron_ingot + quartz + redstone
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:iron_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:quartz",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:redstone",count:1b}}] run scoreboard players set #sf.match sf.state 106
