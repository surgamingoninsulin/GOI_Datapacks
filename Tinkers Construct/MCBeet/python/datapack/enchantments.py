from __future__ import annotations

from beet import Context, JsonFile


def generate_enchantments(ctx: Context) -> None:

    ###########################################################
    ##                      ENCHANTMENTS                     ##
    ###########################################################

    # Hidden marker enchantment applied to all custom tools.
    ctx.data.extra[
        "data/goi_tinkerspack/enchantment/tinkers_lock.json"] = JsonFile({
            "description": {
                "translate": "enchantment.goi_tinkerspack.tinkers_lock",
                "fallback": "Tinker's Lock",
            },
            "supported_items":
            "#minecraft:enchantable/durability",
            "primary_items":
            "#minecraft:enchantable/mining",
            "weight":
            1,
            "max_level":
            1,
            "min_cost": {
                "base": 1,
                "per_level_above_first": 0
            },
            "max_cost": {
                "base": 11,
                "per_level_above_first": 0
            },
            "anvil_cost":
            8,
            "slots": ["mainhand"],
            "effects": {},
        })

    # Broken-state enchantment marker.
    # requirements are behaving as always-on in this target version.
    ctx.data.extra[
        "data/goi_tinkerspack/enchantment/broken_state.json"] = JsonFile({
            "description": {
                "translate": "enchantment.goi_tinkerspack.broken_state",
                "fallback": "Broken State",
            },
            "supported_items":
            "#minecraft:enchantable/durability",
            "primary_items":
            "#minecraft:enchantable/mining",
            "weight":
            1,
            "max_level":
            1,
            "min_cost": {
                "base": 1,
                "per_level_above_first": 0
            },
            "max_cost": {
                "base": 6,
                "per_level_above_first": 0
            },
            "anvil_cost":
            1,
            "slots": ["mainhand"],
            "effects": {},
        })

    # Hidden marker for the Mossball modifier.
    # Tools with this modifier are treated as fully unbreakable by resetting damage.
    ctx.data.extra[
        "data/goi_tinkerspack/enchantment/mossball_lock.json"] = JsonFile({
            "description": {
                "translate": "enchantment.goi_tinkerspack.mossball_lock",
                "fallback": "Mossball Lock",
            },
            "supported_items":
            "#minecraft:enchantable/durability",
            "primary_items":
            "#minecraft:enchantable/mining",
            "weight":
            1,
            "max_level":
            1,
            "min_cost": {
                "base": 1,
                "per_level_above_first": 0
            },
            "max_cost": {
                "base": 8,
                "per_level_above_first": 0
            },
            "anvil_cost":
            1,
            "slots": ["mainhand"],
            "effects": {},
        })

    # Scraper curse enchantment for custom axes.
    ctx.data.extra[
        "data/goi_tinkerspack/enchantment/scraper.json"] = JsonFile({
            "description": {
                "translate": "enchantment.goi_tinkerspack.scraper",
                "fallback": "Scraper Curse",
            },
            "supported_items":
            "#minecraft:enchantable/mining",
            "primary_items":
            "#minecraft:enchantable/mining",
            "weight":
            1,
            "max_level":
            1,
            "min_cost": {
                "base": 15,
                "per_level_above_first": 0
            },
            "max_cost": {
                "base": 35,
                "per_level_above_first": 0
            },
            "anvil_cost":
            8,
            "slots": ["mainhand"],
            "effects": {},
        })

    # Unbreakable curse enchantment for custom tools.
    ctx.data.extra[
        "data/goi_tinkerspack/enchantment/unbreakable.json"] = JsonFile({
            "description": {
                "translate": "enchantment.goi_tinkerspack.unbreakable",
                "fallback": "Unbreakable",
            },
            "supported_items":
            "#minecraft:enchantable/durability",
            "primary_items":
            "#minecraft:enchantable/durability",
            "weight":
            1,
            "max_level":
            1,
            "min_cost": {
                "base": 25,
                "per_level_above_first": 0
            },
            "max_cost": {
                "base": 45,
                "per_level_above_first": 0
            },
            "anvil_cost":
            12,
            "slots": ["mainhand"],
            "effects": {},
        })

    # Register custom curses.
    ctx.data.extra["data/minecraft/tags/enchantment/curse.json"] = JsonFile({
        "values": [
            "goi_tinkerspack:scraper",
            "goi_tinkerspack:unbreakable",
        ]
    })
