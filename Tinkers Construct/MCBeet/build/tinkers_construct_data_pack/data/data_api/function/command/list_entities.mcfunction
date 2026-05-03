#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#
#                      DATAPACK INFO                     #
# ------------------------------------------------------ #
#     Author: GenMode                                    #
#     URL: https://github.com/GenMode/Minecraft/wiki     #
#                                                        #
#%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%#

# Inititalize
playsound minecraft:block.note_block.bit player @s ~ ~ ~ 1 2
tellraw @s {\
    bold: true, \
    color: "light_purple", \
    translate: "----- < %s > -----", \
    with: [{translate: "argument.entity.selector.allEntities"}]}
scoreboard objectives add private.data_api.entities dummy

# Function
function data_api:command/run_function/with_array {\
    function: "data_api:command/list_entities_macro", \
    inputs: [\
        {name: "Allays", type: "[type=minecraft:allay, tag=!private.data_api.checked]"}, \
        {name: "Amphibians", type: "[type=#minecraft:amphibians, tag=!private.data_api.checked]"}, \
        {name: "Armadillos", type: "[type=minecraft:armadillo, tag=!private.data_api.checked]"}, \
        {name: "Armor Stands", type: "[type=minecraft:armor_stand, tag=!private.data_api.checked]"}, \
        {name: "Bats", type: "[type=minecraft:bat, tag=!private.data_api.checked]"}, \
        {name: "Bears", type: "[type=#minecraft:bears, tag=!private.data_api.checked]"}, \
        {name: "Bees", type: "[type=minecraft:bee, tag=!private.data_api.checked]"}, \
        {name: "Blocks", type: "[type=#minecraft:blocks, tag=!private.data_api.checked]"}, \
        {name: "Boats", type: "[type=#minecraft:boats, tag=!private.data_api.checked]"}, \
        {name: "Camels", type: "[type=#minecraft:camels, tag=!private.data_api.checked]"}, \
        {name: "Cats", type: "[type=#minecraft:cats, tag=!private.data_api.checked]"}, \
        {name: "Ender Dragons", type: "[type=minecraft:ender_dragon, tag=!private.data_api.checked]"}, \
        {name: "Farm Animals", type: "[type=#minecraft:farm_animals, tag=!private.data_api.checked]"}, \
        {name: "Creakings", type: "[type=minecraft:creaking, tag=!private.data_api.checked]"}, \
        {name: "Creepers", type: "[type=minecraft:creeper, tag=!private.data_api.checked]"}, \
        {name: "Display", type: "[type=#minecraft:display_entities, tag=!private.data_api.checked]"}, \
        {name: "Dolphins", type: "[type=minecraft:dolphin, tag=!private.data_api.checked]"}, \
        {name: "Elder Guardians", type: "[type=minecraft:elder_guardian, tag=!private.data_api.checked]"}, \
        {name: "End Crystal", type: "[type=minecraft:end_crystal, tag=!private.data_api.checked]"}, \
        {name: "Endermen", type: "[type=minecraft:enderman, tag=!private.data_api.checked]"}, \
        {name: "Endermites", type: "[type=minecraft:endermite, tag=!private.data_api.checked]"}, \
        {name: "Exp Orbs", type: "[type=minecraft:experience_orb, tag=!private.data_api.checked]"}, \
        {name: "Fish", type: "[type=#minecraft:fishes, tag=!private.data_api.checked]"}, \
        {name: "Foxes", type: "[type=minecraft:fox, tag=!private.data_api.checked]"}, \
        {name: "Ghasts", type: "[type=#minecraft:ghasts, tag=!private.data_api.checked]"}, \
        {name: "Giant", type: "[type=minecraft:giant, tag=!private.data_api.checked]"}, \
        {name: "Goats", type: "[type=minecraft:goat, tag=!private.data_api.checked]"}, \
        {name: "Interactions", type: "[type=minecraft:interaction, tag=!private.data_api.checked]"}, \
        {name: "Items", type: "[type=minecraft:item, tag=!private.data_api.checked]"}, \
        {name: "Item Frames", type: "[type=#minecraft:item_frames, tag=!private.data_api.checked]"}, \
        {name: "Golems", type: "[type=#minecraft:golems, tag=!private.data_api.checked]"}, \
        {name: "Guardians", type: "[type=minecraft:guardian, tag=!private.data_api.checked]"}, \
        {name: "Hoglins", type: "[type=#minecraft:hoglins, tag=!private.data_api.checked]"}, \
        {name: "Horses", type: "[type=#minecraft:horses, tag=!private.data_api.checked]"}, \
        {name: "Leashes", type: "[type=minecraft:leash_knot, tag=!private.data_api.checked]"}, \
        {name: "Lightning", type: "[type=minecraft:lightning_bolt, tag=!private.data_api.checked]"}, \
        {name: "Llamas", type: "[type=#minecraft:llamas, tag=!private.data_api.checked]"}, \
        {name: "Mannequins", type: "[type=minecraft:mannequin, tag=!private.data_api.checked]"}, \
        {name: "Markers", type: "[type=minecraft:marker, tag=!private.data_api.checked]"}, \
        {name: "Minecarts", type: "[type=#minecraft:minecarts, tag=!private.data_api.checked]"}, \
        {name: "Mooshrooms", type: "[type=minecraft:mooshroom, tag=!private.data_api.checked]"}, \
        {name: "Nautili", type: "[type=#minecraft:nautiluses, tag=!private.data_api.checked]"}, \
        {name: "Paintings", type: "[type=minecraft:painting, tag=!private.data_api.checked]"}, \
        {name: "Parrot", type: "[type=minecraft:parrot, tag=!private.data_api.checked]"}, \
        {name: "Phantoms", type: "[type=minecraft:phantom, tag=!private.data_api.checked]"}, \
        {name: "Piglins", type: "[type=#minecraft:piglins, tag=!private.data_api.checked]"}, \
        {name: "Players", type: "[type=minecraft:player, tag=!private.data_api.checked]"}, \
        {name: "Projectiles", type: "[type=#minecraft:projectiles, tag=!private.data_api.checked]"}, \
        {name: "Rabbits", type: "[type=minecraft:rabbit, tag=!private.data_api.checked]"}, \
        {name: "Raiders", type: "[type=#minecraft:raiders, tag=!private.data_api.checked]"}, \
        {name: "Shulkers", type: "[type=minecraft:shulker, tag=!private.data_api.checked]"}, \
        {name: "Silverfish", type: "[type=minecraft:silverfish, tag=!private.data_api.checked]"}, \
        {name: "Skeletons", type: "[type=#minecraft:skeletons, tag=!private.data_api.checked]"}, \
        {name: "Slime", type: "[type=#minecraft:slimes, tag=!private.data_api.checked]"}, \
        {name: "Sniffers", type: "[type=minecraft:sniffer, tag=!private.data_api.checked]"}, \
        {name: "Striders", type: "[type=minecraft:strider, tag=!private.data_api.checked]"}, \
        {name: "Spiders", type: "[type=#minecraft:spiders, tag=!private.data_api.checked]"}, \
        {name: "Squids", type: "[type=#minecraft:squids, tag=!private.data_api.checked]"}, \
        {name: "Turtles", type: "[type=minecraft:turtle, tag=!private.data_api.checked]"}, \
        {name: "Villagers", type: "[type=#minecraft:villagers, tag=!private.data_api.checked]"}, \
        {name: "Wardens", type: "[type=minecraft:warden, tag=!private.data_api.checked]"}, \
        {name: "Withers", type: "[type=minecraft:wither, tag=!private.data_api.checked]"}, \
        {name: "Wolf", type: "[type=minecraft:wolf, tag=!private.data_api.checked]"}, \
        {name: "Zombies", type: "[type=#minecraft:zombies, tag=!private.data_api.checked]"}, \
        {name: "Other", type: "[tag=!private.data_api.checked]"}]}

# Close
tag @e remove private.data_api.checked
execute unless score *check private.data_api.entities matches 1.. \
    run tellraw @s {\
        color: "gold", \
        translate: "- %s", \
        with: [{fallback: "No entities were found", translate: "feedback.data_api.entities_list_fail"}]}
scoreboard objectives remove private.data_api.entities