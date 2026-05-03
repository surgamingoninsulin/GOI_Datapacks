from __future__ import annotations

from pathlib import Path

from beet import Context, JsonFile, TextFile

from python.datapack.blocks.common import copy_first_existing, merge_function_tag


def generate_crystal_bench(ctx: Context, sources_dir: Path) -> None:
    merge_function_tag(
        ctx,
        "data/smithed.custom_block/tags/function/event/on_place.json",
        ["surgoi.crystal_bench:v0.9.0/block/place"],
    )
    merge_function_tag(
        ctx,
        "data/smithed.crafter/tags/function/event/break.json",
        ["surgoi.crystal_bench:v0.9.0/block/break"],
    )

    ctx.data.extra["data/surgoi.crystal_bench/function/v0.9.0/block/place.mcfunction"] = TextFile(
        'execute if data storage smithed.custom_block:main {blockApi:{id:"surgoi:crystal_bench"}} run function surgoi.crystal_bench:v0.9.0/block/table/place'
    )
    ctx.data.extra["data/surgoi.crystal_bench/function/v0.9.0/block/break.mcfunction"] = TextFile(
        'execute if data entity @s equipment.head.components{"minecraft:item_model":"surgoi.crystal_bench:table"} run summon item ~ ~ ~ {Item:{id:"minecraft:furnace",count:1,components:{"minecraft:item_name":{translate:"block.surgoi.crystal_bench",italic:0b},"minecraft:rarity":"common","minecraft:item_model":"surgoi.crystal_bench:table","minecraft:container":[{slot:0,item:{id:"minecraft:stone",count:1,components:{"minecraft:item_model":"surgoi.crystal_bench:table","minecraft:custom_data":{goi_bench_type:"crystal",smithed:{block:{id:"surgoi:crystal_bench"}}}}}}],"minecraft:custom_data":{smithed:{id:"surgoi:crystal_bench"}},"minecraft:tooltip_display":{hidden_components:["minecraft:container"]}}}}'
    )

    gui_candidates = [
        sources_dir / "goi_tinkers" / "textures" / "gui" / "generic_bench.png",
        sources_dir / "assets" / "goi_tinkerspack" / "textrures" / "gui" / "generic_bench.png",
        sources_dir / "assets" / "goi_tinkerspack" / "textures" / "gui" / "generic_bench.png",
        sources_dir / "textures" / "gui" / "genric_bench.png",
        sources_dir / "textures" / "gui" / "generic_bench.png",
    ]
    copy_first_existing(
        ctx,
        "assets/surgoi.crystal_bench/textures/gui/table.png",
        gui_candidates,
    )

    block_candidates = [
        sources_dir / "blocks" / "crystal_bench.png",
        sources_dir / "textures" / "block" / "crystal_bench.png",
        sources_dir / "assets" / "goi_tinkerspack" / "textures" / "block" / "crystal_bench.png",
        sources_dir / "assets" / "goi_tinkerspack" / "textrures" / "block" / "crystal_bench.png",
    ]
    copy_first_existing(
        ctx,
        "assets/surgoi.crystal_bench/textures/block/crystal_bench.png",
        block_candidates,
    )

    ctx.assets.extra["assets/surgoi.crystal_bench/lang/en_us.json"] = JsonFile({
        "block.surgoi.crystal_bench": "Crystal Bench",
        "block.surgoi.crystal_bench.gui": "\uc000 \uc002\uc001%s",
    })
    ctx.assets.extra["assets/surgoi.crystal_bench/font/gui.json"] = JsonFile({
        "providers": [
            {
                "type": "space",
                "advances": {
                    " ": 4,
                    "\uc000": -12,
                    "\uc001": -166,
                },
            },
            {
                "type": "bitmap",
                "file": "surgoi.crystal_bench:gui/table.png",
                "ascent": 14,
                "height": 176.0,
                "chars": ["\uc002"],
            },
            {
                "type": "space",
                "advances": {
                    " ": 4,
                    "\uc000": -12,
                    "\uc001": -166,
                },
            },
            {
                "type": "bitmap",
                "file": "surgoi.crystal_bench:gui/table.png",
                "ascent": 14,
                "height": 176.0,
                "chars": ["\uc002"],
            },
        ]
    })

    ctx.assets.extra["assets/surgoi.crystal_bench/models/item/table.json"] = JsonFile({
        "credit": "Made with Blockbench",
        "parent": "minecraft:block/cube",
        "texture_size": [64, 32],
        "textures": {
            "0": "surgoi.crystal_bench:block/crystal_bench",
            "particle": "surgoi.crystal_bench:block/crystal_bench",
        },
        "elements": [{
            "from": [0, 0, 0],
            "to": [16, 16, 16],
            "faces": {
                "north": {"uv": [4, 8, 8, 16], "texture": "#0"},
                "east": {"uv": [0, 8, 4, 16], "texture": "#0"},
                "south": {"uv": [12, 8, 16, 16], "texture": "#0"},
                "west": {"uv": [8, 8, 12, 16], "texture": "#0"},
                "up": {"uv": [4, 0, 8, 8], "texture": "#0"},
                "down": {"uv": [8, 0, 12, 8], "texture": "#0"},
            },
        }],
        "display": {
            "thirdperson_righthand": {
                "rotation": [75, 45, 0],
                "translation": [0, 2.5, 0],
                "scale": [0.375, 0.375, 0.375],
            },
            "thirdperson_lefthand": {
                "rotation": [75, 45, 0],
                "translation": [0, 2.5, 0],
                "scale": [0.375, 0.375, 0.375],
            },
            "firstperson_righthand": {
                "rotation": [0, 45, 0],
                "scale": [0.4, 0.4, 0.4],
            },
            "firstperson_lefthand": {
                "rotation": [0, 225, 0],
                "scale": [0.4, 0.4, 0.4],
            },
            "ground": {
                "translation": [0, 3, 0],
                "scale": [0.25, 0.25, 0.25],
            },
            "gui": {
                "rotation": [30, 225, 0],
                "scale": [0.625, 0.625, 0.625],
            },
            "head": {
                "translation": [0, -30.43, 0],
                "scale": [1.601, 1.601, 1.601],
            },
            "fixed": {
                "scale": [0.5, 0.5, 0.5],
            },
        },
    })
    ctx.assets.extra["assets/surgoi.crystal_bench/items/table.json"] = JsonFile({
        "model": {
            "type": "model",
            "model": "surgoi.crystal_bench:item/table",
        }
    })

    ctx.data.extra["data/goi_tinkerspack/recipe/block/crystal_bench.json"] = JsonFile({
        "type": "minecraft:crafting_shaped",
        "pattern": [
            " # ",
            "#C#",
            "PPP",
        ],
        "key": {
            "#": "minecraft:amethyst_shard",
            "C": "minecraft:crafting_table",
            "P": "#minecraft:planks",
        },
        "result": {
            "id": "minecraft:furnace",
            "count": 1,
            "components": {
                "minecraft:item_name": {
                    "translate": "block.surgoi.crystal_bench",
                    "italic": False,
                },
                "minecraft:item_model": "surgoi.crystal_bench:table",
                "minecraft:rarity": "common",
                "minecraft:container": [{
                    "slot": 0,
                    "item": {
                        "id": "minecraft:stone",
                        "count": 1,
                        "components": {
                            "minecraft:item_model": "surgoi.crystal_bench:table",
                            "minecraft:custom_data": {
                                "goi_bench_type": "crystal",
                                "smithed": {
                                    "block": {
                                        "id": "surgoi:crystal_bench"
                                    }
                                }
                            },
                        },
                    },
                }],
                "minecraft:custom_data": {
                    "smithed": {
                        "id": "surgoi:crystal_bench"
                    }
                },
                "minecraft:tooltip_display": {
                    "hidden_components": ["minecraft:container"]
                },
            },
        },
    })

    place_function = """
execute if block ~ ~ ~ furnace[facing=north] run summon armor_stand ~ ~-0.5 ~ {Rotation:[180.0f,0.0f],Tags:["surgoi.crystal_bench","smithed.crafter","smithed.armor_stand"],Invisible:1b,Marker:1b,NoGravity:1b,equipment:{head:{id:"minecraft:furnace",count:1,components:{"minecraft:item_model":"surgoi.crystal_bench:table"}}}}
execute if block ~ ~ ~ furnace[facing=south] run summon armor_stand ~ ~-0.5 ~ {Rotation:[0.0f,0.0f],Tags:["surgoi.crystal_bench","smithed.crafter","smithed.armor_stand"],Invisible:1b,Marker:1b,NoGravity:1b,equipment:{head:{id:"minecraft:furnace",count:1,components:{"minecraft:item_model":"surgoi.crystal_bench:table"}}}}
execute if block ~ ~ ~ furnace[facing=east] run summon armor_stand ~ ~-0.5 ~ {Rotation:[-90.0f,0.0f],Tags:["surgoi.crystal_bench","smithed.crafter","smithed.armor_stand"],Invisible:1b,Marker:1b,NoGravity:1b,equipment:{head:{id:"minecraft:furnace",count:1,components:{"minecraft:item_model":"surgoi.crystal_bench:table"}}}}
execute if block ~ ~ ~ furnace[facing=west] run summon armor_stand ~ ~-0.5 ~ {Rotation:[90.0f,0.0f],Tags:["surgoi.crystal_bench","smithed.crafter","smithed.armor_stand"],Invisible:1b,Marker:1b,NoGravity:1b,equipment:{head:{id:"minecraft:furnace",count:1,components:{"minecraft:item_model":"surgoi.crystal_bench:table"}}}}
setblock ~ ~ ~ barrel[facing=up]{CustomName:{translate:"block.surgoi.crystal_bench.gui",font:"surgoi.crystal_bench:gui",color:"white",with:[{translate:"block.surgoi.crystal_bench",color:"#3F3F3F",font:"minecraft:default"}]}}
""".strip("\n")
    ctx.data.extra["data/surgoi.crystal_bench/function/v0.9.0/block/table/place.mcfunction"] = TextFile(place_function)
