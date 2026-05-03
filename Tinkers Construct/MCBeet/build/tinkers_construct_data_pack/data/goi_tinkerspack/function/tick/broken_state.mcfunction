tag @a remove goi_broken_state
execute as @a if data entity @s SelectedItem{components:{"minecraft:damage":58,"minecraft:custom_data":{goi_item_type:"tool",goi_head_material:"wood"}}} run tag @s add goi_broken_state
execute as @a if data entity @s SelectedItem{components:{"minecraft:damage":130,"minecraft:custom_data":{goi_item_type:"tool",goi_head_material:"stone"}}} run tag @s add goi_broken_state
execute as @a if data entity @s SelectedItem{components:{"minecraft:damage":79,"minecraft:custom_data":{goi_item_type:"tool",goi_head_material:"bone"}}} run tag @s add goi_broken_state
effect clear @a[tag=!goi_broken_state] minecraft:mining_fatigue
effect give @a[tag=goi_broken_state] minecraft:mining_fatigue 2 4 true