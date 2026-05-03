from __future__ import annotations

from beet import Context, JsonFile


def generate_modifiers(ctx: Context) -> None:
    # Apply permanent unbreakable curse and fully heal durability.
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/apply_unbreakable_enchant.json"] = JsonFile(
            [{
                "function": "minecraft:set_components",
                "components": {
                    "minecraft:damage": 0,
                    "minecraft:enchantments": {
                        "goi_tinkerspack:tinkers_lock": 1,
                        "goi_tinkerspack:broken_state": 1,
                        "goi_tinkerspack:unbreakable": 1
                    },
                },
            }])

    # Force tool durability to full.
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/unbreakable_full_durability.json"] = JsonFile(
            [{
                "function": "minecraft:set_components",
                "components": {
                    "minecraft:damage": 0
                },
            }])

    # Final tool modifier application from magic moss ball.
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/magic_mossball_unbreakable.json"] = JsonFile(
            [{
                "function": "minecraft:set_components",
                "components": {
                    "minecraft:damage": 0,
                    "minecraft:enchantments": {
                        "goi_tinkerspack:mossball_lock": 1
                    },
                    "minecraft:custom_data": {
                        "goi_modifier_magic_moss_ball": 1,
                    },
                },
            }])

    # Applies moss ball components to a plain dropped test_instance_block entity item.
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/moss_ball_drop.json"] = JsonFile(
            [{
                "function": "minecraft:set_components",
                "components": {
                    "minecraft:item_name": {
                        "translate": "goi_tinkerspack.item.moss_ball.name",
                        "fallback": "Moss Ball",
                        "italic": False,
                    },
                    "minecraft:custom_data": {
                        "goi_item_type": "modifier",
                        "goi_modifier_type": "moss_ball",
                    },
                    "minecraft:custom_model_data": {
                        "strings": ["goi_tinkerspack.moss_ball"]
                    },
                },
            }])

    # Scraper curse wear modifiers: add exactly 1 damage by material tier.
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/scraper_wear_wood.json"] = JsonFile(
            [{
                "function": "minecraft:set_damage",
                "damage": 0.0169491525,
                "add": True,
            }])
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/scraper_wear_stone.json"] = JsonFile(
            [{
                "function": "minecraft:set_damage",
                "damage": 0.0076335878,
                "add": True,
            }])
    ctx.data.extra[
        "data/goi_tinkerspack/item_modifier/modifier/scraper_wear_bone.json"] = JsonFile(
            [{
                "function": "minecraft:set_damage",
                "damage": 0.0125,
                "add": True,
            }])
