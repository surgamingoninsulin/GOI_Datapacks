from __future__ import annotations

from beet import Context, JsonFile


def generate_items(ctx: Context) -> None:
    # Universal blueprint item recipe moved out of parts.py.
    ctx.data.extra[
        "data/goi_tinkerspack/recipe/universal_blueprint.json"] = JsonFile({
            "type":
            "minecraft:crafting_shapeless",
            "category":
            "misc",
            "ingredients": ["minecraft:blue_dye", "minecraft:paper"],
            "result": {
                "id": "minecraft:barrier",
                "components": {
                    "minecraft:item_name": {
                        "translate":
                        "goi_tinkerspack.item.universal_blueprint.name",
                        "fallback": "Universal Blueprint",
                        "color": "white",
                        "bold": False,
                    },
                    "minecraft:enchantment_glint_override":
                    False,
                    "minecraft:custom_data": {
                        "goi_item_type": "blueprint",
                        "goi_blueprint_type": "universal",
                        "smithed": {
                            "ignore": {
                                "functionality": 1,
                                "crafting": 1
                            }
                        },
                    },
                    "minecraft:item_model":
                    "minecraft:barrier",
                    "minecraft:custom_model_data": {
                        "strings": ["goi_tinkerspack.universal_blueprint"]
                    },
                    "minecraft:lore": [{
                        "translate":
                        "goi_tinkerspack.item.universal_blueprint.lore_1",
                        "fallback":
                        "A strange blue paper i could write on it.",
                    }],
                },
            },
        })

    # Base moss ball item for modifier workflow.
    ctx.data.extra[
        "data/goi_tinkerspack/recipe/moss_ball_debug.json"] = JsonFile({
            "type":
            "minecraft:crafting_shapeless",
            "category":
            "misc",
            "ingredients": ["minecraft:moss_block"],
            "result": {
                "id": "minecraft:test_instance_block",
                "components": {
                    "minecraft:item_name": {
                        "translate": "goi_tinkerspack.item.moss_ball.name",
                        "fallback": "Moss Ball",
                        "color": "dark_green",
                        "bold": False,
                    },
                    "minecraft:custom_data": {
                        "goi_item_type": "modifier",
                        "goi_modifier_type": "moss_ball",
                        "smithed": {
                            "ignore": {
                                "functionality": 1,
                                "crafting": 1
                            }
                        },
                    },
                    "minecraft:item_model":
                    "minecraft:test_instance_block",
                    "minecraft:custom_model_data": {
                        "strings": ["goi_tinkerspack.moss_ball"]
                    },
                    "minecraft:lore": [{
                        "translate":
                        "goi_tinkerspack.item.moss_ball.lore_1",
                        "fallback":
                        "Collected from scraped moss.",
                    }],
                },
            },
        })

    # Infused gem chance drop from lapis ores.
    gem_components = {
        "minecraft:item_name": {
            "translate": "goi_tinkerspack.item.infused_gem.name",
            "fallback": "Infused Gem",
            "color": "aqua",
            "bold": False,
        },
        "minecraft:custom_data": {
            "goi_item_type": "infusion",
            "goi_infusion_type": "infused_gem",
            "smithed": {
                "ignore": {
                    "functionality": 1,
                    "crafting": 1
                }
            },
        },
        "minecraft:item_model": "minecraft:test_instance_block",
        "minecraft:custom_model_data": {
            "strings": ["goi_tinkerspack.infused_gem"]
        },
        "minecraft:enchantment_glint_override": True,
    }
    lapis_base_pool = {
        "rolls": 1,
        "entries": [{
            "type": "minecraft:item",
            "name": "minecraft:lapis_lazuli",
            "functions": [{
                "function": "minecraft:set_count",
                "count": {
                    "type": "minecraft:uniform",
                    "min": 4.0,
                    "max": 9.0
                }
            }, {
                "function": "minecraft:apply_bonus",
                "enchantment": "minecraft:fortune",
                "formula": "minecraft:ore_drops"
            }, {
                "function": "minecraft:explosion_decay"
            }]
        }]
    }
    infused_bonus_pool = {
        "rolls": 1,
        "entries": [{
            "type": "minecraft:item",
            "name": "minecraft:test_instance_block",
            "functions": [{
                "function": "minecraft:set_components",
                "components": gem_components
            }]
        }],
        "conditions": [{
            "condition": "minecraft:random_chance",
            "chance": 0.18
        }]
    }
    for ore in ("lapis_ore", "deepslate_lapis_ore"):
        ctx.data.extra[f"data/minecraft/loot_table/blocks/{ore}.json"] = JsonFile({
            "type": "minecraft:block",
            "pools": [
                lapis_base_pool,
                infused_bonus_pool,
            ]
        })

    # Viridite gem chance drop from emerald ores (same chance as infused gem).
    viridite_components = {
        "minecraft:item_name": {
            "translate": "goi_tinkerspack.item.viridite_gem.name",
            "fallback": "Viridite Gem",
            "color": "green",
            "bold": False,
        },
        "minecraft:custom_data": {
            "goi_item_type": "infusion",
            "goi_infusion_type": "viridite_gem",
            "smithed": {
                "ignore": {
                    "functionality": 1,
                    "crafting": 1
                }
            },
        },
        "minecraft:item_model": "minecraft:test_instance_block",
        "minecraft:custom_model_data": {
            "strings": ["goi_tinkerspack.viridite_gem"]
        },
        "minecraft:enchantment_glint_override": True,
    }
    emerald_base_pool = {
        "rolls": 1,
        "entries": [{
            "type": "minecraft:item",
            "name": "minecraft:emerald",
            "functions": [{
                "function": "minecraft:apply_bonus",
                "enchantment": "minecraft:fortune",
                "formula": "minecraft:ore_drops"
            }, {
                "function": "minecraft:explosion_decay"
            }]
        }]
    }
    viridite_bonus_pool = {
        "rolls": 1,
        "entries": [{
            "type": "minecraft:item",
            "name": "minecraft:test_instance_block",
            "functions": [{
                "function": "minecraft:set_components",
                "components": viridite_components
            }]
        }],
        "conditions": [{
            "condition": "minecraft:random_chance",
            "chance": 0.18
        }]
    }
    for ore in ("emerald_ore", "deepslate_emerald_ore"):
        ctx.data.extra[f"data/minecraft/loot_table/blocks/{ore}.json"] = JsonFile({
            "type": "minecraft:block",
            "pools": [
                emerald_base_pool,
                viridite_bonus_pool,
            ]
        })
