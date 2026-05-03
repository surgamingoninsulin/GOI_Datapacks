#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




scoreboard objectives add dynamic_crafting.values dummy
scoreboard objectives add dynamic_crafting.config trigger

execute unless data storage dynamic_crafting:config values as @a run tellraw @s [{text:"\n+---------- ",color:"dark_gray"},{text:"<",color:"white"},{text:"Dynamic",color:"#FFF000"},{text:"Crafting",color:"#FFAA00"},{text:">",color:"white"},{text:" ----------+\n",color:"dark_gray"},{text:"\n   Hello ",color:"white"},{selector:"@s",color:"yellow"},{text:"!\n   Thank you for using ",color:"white"},{text:"Dynamic Crafting!\n",color:"white",click_event:{action:"open_url",url:"https://modrinth.com/datapack/dynamic-crafting"},hover_event:{action:"show_text",value:"Click to go to the modrinth page"}},{text:"\n   -> Made by Youly\n",color:"gray",click_event:{action:"open_url",url:"https://www.youtube.com/@Youly232"},hover_event:{action:"show_text",value:"Click to view my Youtube channel"}},{text:"\n+----------------------------------+\n",color:"dark_gray"}]

execute unless data storage dynamic_crafting:config values run function dynamic_crafting:config/reset