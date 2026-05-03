#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




loot spawn ~ ~ ~ loot dynamic_crafting:drop

tag @n[type=item,nbt={Age:0s},tag=!dynamic_crafting.result.remainder,tag=!dynamic_crafting.result,tag=!dynamic_crafting.result.init] add dynamic_crafting.result.remainder

data modify entity @n[tag=dynamic_crafting.result.remainder,tag=!dynamic_crafting.result.init] Item set from entity @n[tag=dynamic_crafting.result.visual,distance=0..0.25] data."dynamic_crafting:remainders"[0]

tag @n[tag=dynamic_crafting.result.remainder,tag=!dynamic_crafting.result.init] add dynamic_crafting.result.init


data remove entity @n[tag=dynamic_crafting.result.visual,distance=0..0.25] data."dynamic_crafting:remainders"[0]
execute if data entity @n[tag=dynamic_crafting.result.visual,distance=0..0.25] data."dynamic_crafting:remainders"[] run function dynamic_crafting:craft/remainder/spawn