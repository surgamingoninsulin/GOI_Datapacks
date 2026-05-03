from __future__ import annotations

from pathlib import Path

from beet import Context, JsonFile, TextFile

from python.datapack.blocks.crystal_bench import generate_crystal_bench
from python.datapack.blocks.repair_bench import generate_repair_bench


def generate_blocks(ctx: Context, sources_dir: Path) -> None:
    # Silence vanilla barrel sounds used by bench GUI containers.
    ctx.assets.extra["assets/minecraft/sounds.json"] = JsonFile({
        "block.barrel.open": {
            "replace": True,
            "sounds": []
        },
        "block.barrel.close": {
            "replace": True,
            "sounds": []
        },
    })

    # Keep crafter inputs constrained to the two visible side slots.
    blocked_slots = [2, 3, 4, 12, 20, 21, 22]
    extra_blocked = [0, 1, 5, 6, 7, 8, 9, 10, 14, 15, 17, 18, 19, 23, 24, 25, 26]
    all_blocked = sorted(set(blocked_slots + extra_blocked))
    ctx.data.extra["data/smithed.crafter/predicate/block/table/invalid_items.json"] = JsonFile({
        "condition": "minecraft:any_of",
        "terms": [{
            "condition": "minecraft:location_check",
            "predicate": {
                "block": {
                    "blocks": ["minecraft:barrel"],
                    "nbt": f"{{Items:[{{Slot:{slot}b}}]}}",
                }
            },
        } for slot in all_blocked]
    })

    shift_click_main = """
####################
# Commands to total the extra shift-clicked items needed
####################

# Find the total number of output items needed from allowed slots only.
scoreboard players set $temp2 smithed.data 1000
execute store result score @s smithed.data run data get block ~ ~ ~ Items[{Slot: 11b}].count
execute if score @s smithed.data matches 1.. if score @s smithed.data < $temp2 smithed.data run scoreboard players operation $temp2 smithed.data = @s smithed.data
execute store result score @s smithed.data run data get block ~ ~ ~ Items[{Slot: 13b}].count
execute if score @s smithed.data matches 1.. if score @s smithed.data < $temp2 smithed.data run scoreboard players operation $temp2 smithed.data = @s smithed.data

scoreboard players remove $temp2 smithed.data 1
execute if score $temp2 smithed.data matches 1..64 run function smithed.crafter:v0.9.0/block/table/crafting/output/shift_click/calculate_extras
""".strip("\n")
    ctx.data.extra[
        "data/smithed.crafter/function/v0.9.0/block/table/crafting/output/shift_click/main.mcfunction"
    ] = TextFile(shift_click_main)

    shift_click_calculate = """
####################
# Creates the extra output items that are needed
####################

# Remove the required number of ingredients from allowed slots only.
execute store result score @s smithed.data run data get block ~ ~ ~ Items[{Slot: 11b}].count
scoreboard players operation @s smithed.data -= $temp2 smithed.data
item modify block ~ ~ ~ container.11 smithed.crafter:v0.9.0/set_count_from_score

execute store result score @s smithed.data run data get block ~ ~ ~ Items[{Slot: 13b}].count
scoreboard players operation @s smithed.data -= $temp2 smithed.data
item modify block ~ ~ ~ container.13 smithed.crafter:v0.9.0/set_count_from_score

# $temp2 now stores how many extra outputs are needed.
function smithed.crafter:v0.9.0/block/table/crafting/input/read_barrel
data modify storage smithed.crafter:main root.temp.item set from block ~ ~ ~ Items[{Slot: 16b}]
data remove block ~ ~ ~ Items[{Slot: 16b}]

execute as @p[distance=..12, tag=smithed.inside_crafter, tag=smithed.shift_clicked] at @s run function smithed.crafter:v0.9.0/block/table/crafting/output/shift_click/spawn_extra_items
function smithed.crafter:v0.9.0/block/table/crafting/input/read_barrel
tag @s remove smithed.crafter.assembled_output
data modify entity @s equipment.head.components."minecraft:custom_data".smithed.stored_output set value {Slot: 16b}
data modify entity @s equipment.head.components."minecraft:custom_data".smithed.stored_barrel_data set from block ~ ~ ~ Items
""".strip("\n")
    ctx.data.extra[
        "data/smithed.crafter/function/v0.9.0/block/table/crafting/output/shift_click/calculate_extras.mcfunction"
    ] = TextFile(shift_click_calculate)

    shift_click_spawn_extra = """
############################################################
# Description: Spawns the extra items needed from creating an extra
############################################################

summon item ~ ~ ~ {Tags:["smithed.extra_item"],Item:{id:"minecraft:stone",count:1}}
data modify entity @e[tag=smithed.extra_item,type=item,limit=1,sort=nearest] Item set from storage smithed.crafter:main root.temp.item
tag @e[tag=smithed.extra_item,type=item,limit=1,sort=nearest] remove smithed.extra_item
scoreboard players remove $temp2 smithed.data 1
execute if score $temp2 smithed.data matches 1.. run function smithed.crafter:v0.9.0/block/table/crafting/output/shift_click/spawn_extra_items
""".strip("\n")
    ctx.data.extra[
        "data/smithed.crafter/function/v0.9.0/block/table/crafting/output/shift_click/spawn_extra_items.mcfunction"
    ] = TextFile(shift_click_spawn_extra)

    manage_invalids_move = """
####################
# Moves invalid items
####################

# Move the item slots around (only allowed recipe slots).
scoreboard players set @s smithed.data 0
execute store result score @s smithed.data if entity @s[scores={smithed.data=0}] unless block ~ ~ ~ barrel{Items:[{Slot:11b}]} run data modify block ~ ~ ~ Items[{Slot:0b}].Slot set value 11b
execute store result score @s smithed.data if entity @s[scores={smithed.data=0}] unless block ~ ~ ~ barrel{Items:[{Slot:13b}]} run data modify block ~ ~ ~ Items[{Slot:0b}].Slot set value 13b

# If things are still invalid, throw them out.
execute if entity @s[predicate=smithed.crafter:block/table/invalid_items] run function smithed.crafter:v0.9.0/block/table/crafting/manage_invalids/export
""".strip("\n")
    ctx.data.extra[
        "data/smithed.crafter/function/v0.9.0/block/table/crafting/manage_invalids/move.mcfunction"
    ] = TextFile(manage_invalids_move)

    generate_crystal_bench(ctx, sources_dir)
    generate_repair_bench(ctx, sources_dir)
