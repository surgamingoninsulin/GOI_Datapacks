scoreboard players set #sf.match sf.state 0

# 201 aluminum_ingot: sand + clay_ball + coal
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:sand",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:clay_ball",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:coal",count:1b}}] run scoreboard players set #sf.match sf.state 201

# 202 brass_ingot: copper_ingot + quartz + coal
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:copper_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:quartz",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:coal",count:1b}}] run scoreboard players set #sf.match sf.state 202

# 203 bronze_ingot: copper_ingot + gold_nugget + coal
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:copper_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:gold_nugget",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:coal",count:1b}}] run scoreboard players set #sf.match sf.state 203

# 204 steel_ingot: iron_ingot + coal + blaze_powder
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:iron_ingot",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:coal",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:blaze_powder",count:1b}}] run scoreboard players set #sf.match sf.state 204

# 205 hardened_glass: sand + blaze_powder + magma_cream
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:sand",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:blaze_powder",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:magma_cream",count:1b}}] run scoreboard players set #sf.match sf.state 205

# 206 nether_alloy: nether_brick + quartz + blaze_powder
execute if score #sf.match sf.state matches 0 if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:nether_brick",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:quartz",count:1b}}] if entity @e[type=minecraft:item,distance=..1.8,nbt={Item:{id:"minecraft:blaze_powder",count:1b}}] run scoreboard players set #sf.match sf.state 206
