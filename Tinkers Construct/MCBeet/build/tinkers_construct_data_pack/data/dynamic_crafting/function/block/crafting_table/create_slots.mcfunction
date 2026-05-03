#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




$execute rotated $(rot) 0 positioned ^0.3125 ^1 ^0.3125 run function dynamic_crafting:slot/new {slot:8,rot:$(rot)}
$execute rotated $(rot) 0 positioned ^0.5 ^1 ^0.3125 run function dynamic_crafting:slot/new {slot:7,rot:$(rot)}
$execute rotated $(rot) 0 positioned ^0.6875 ^1 ^0.3125 run function dynamic_crafting:slot/new {slot:6,rot:$(rot)}

$execute rotated $(rot) 0 positioned ^0.3125 ^1 ^0.5 run function dynamic_crafting:slot/new {slot:5,rot:$(rot)}
$execute rotated $(rot) 0 positioned ^0.5 ^1 ^0.5 run function dynamic_crafting:slot/new {slot:4,rot:$(rot)}
$execute rotated $(rot) 0 positioned ^0.6875 ^1 ^0.5 run function dynamic_crafting:slot/new {slot:3,rot:$(rot)}

$execute rotated $(rot) 0 positioned ^0.3125 ^1 ^0.6875 run function dynamic_crafting:slot/new {slot:2,rot:$(rot)}
$execute rotated $(rot) 0 positioned ^0.5 ^1 ^0.6875 run function dynamic_crafting:slot/new {slot:1,rot:$(rot)}
$execute rotated $(rot) 0 positioned ^0.6875 ^1 ^0.6875 run function dynamic_crafting:slot/new {slot:0,rot:$(rot)}

$execute rotated $(rot) 0 positioned ^0.5 ^0.6 ^0.5 run summon marker ^ ^ ^ {Tags:["dynamic_crafting.block.crafting_table.tick"]}

$execute if data storage dynamic_crafting:config {values:{crafting_orientation_indicator:1}} positioned ^0.5 ^0.5 ^0.5 run summon text_display ~ ~0.5 ~ {Rotation:[$(rot)F,90F],Tags:["dynamic_crafting.direction.indicator"],transformation:[-0.5f,0f,0f,0.006f,0f,0.5f,0f,-0.445f,0f,0f,-0.5f,0f,0f,0f,0f,1f],text:{color:"#4A2B18",text:"↑"},background:16711680}