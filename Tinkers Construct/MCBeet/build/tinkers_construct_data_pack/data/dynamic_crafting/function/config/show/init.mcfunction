#########################################
#					#
#	Dynamic Crafting by Youly	#
#					#
#########################################




execute unless data storage dynamic_crafting:config values run function dynamic_crafting:config/reset

data modify storage dynamic_crafting:config.temp.values values set from storage dynamic_crafting:config values
data merge storage dynamic_crafting:config.temp.values {values:{item_count_new:"$(item_count_new)",item_animation_new:"$(item_animation_new)",result_flick_new:"$(result_flick_new)",crafter_gui_new:"$(crafter_gui_new)",crafting_table_gui_new:"$(crafting_table_gui_new)",item_sounds_new:"$(item_sounds_new)",crafting_orientation_indicator_new:"$(crafting_orientation_indicator_new)",result_glow_new:"$(result_glow_new)",max_per_chunk_new:"$(max_per_chunk_new)",block_conversion_new:"$(block_conversion_new)",block_tick_distance_new:"$(block_tick_distance_new)"}}

function dynamic_crafting:config/show/process with storage dynamic_crafting:config.temp.values values

data remove storage dynamic_crafting:config.temp.values values