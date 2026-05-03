#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute if data storage dynamic_crafting:config {values:{crafter_gui:0}} run function dynamic_crafting:player/close_gui {message:"Crafter GUI is disabled"}

advancement revoke @s only dynamic_crafting:interact_crafter