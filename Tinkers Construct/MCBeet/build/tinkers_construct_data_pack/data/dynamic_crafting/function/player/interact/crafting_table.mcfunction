#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute if data storage dynamic_crafting:config {values:{block_conversion:1}} run function dynamic_crafting:raycast/crafting_table/init
execute if data storage dynamic_crafting:config {values:{crafting_table_gui:0}} run function dynamic_crafting:player/close_gui {message:"Crafting Table GUI is disabled"}

advancement revoke @s only dynamic_crafting:interact_crafting_table