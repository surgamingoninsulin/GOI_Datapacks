from __future__ import annotations

from beet import Context, JsonFile


def _add(ctx: Context, path: str, payload: dict) -> None:
    ctx.data.extra[path] = JsonFile(payload)


def generate_advanements(ctx: Context) -> None:
    root = "data/goi_tinkerspack/advancement"

    _add(
        ctx,
        f"{root}/tree/root.json",
        {
            "criteria": {
                "root": {
                    "trigger": "minecraft:tick"
                }
            },
            "display": {
                "announce_to_chat": False,
                "background": "minecraft:block/oak_planks",
                "description": {
                    "translate":
                    "goi_tinkerspack.advancement.root.description",
                    "fallback":
                    "Tinkers Construct in a datapack to fit in vanilla",
                },
                "icon": {
                    "id": "minecraft:barrier",
                    "count": 1,
                    "components": {
                        "minecraft:custom_model_data": {
                            "strings": ["goi_tinkerspack.universal_blueprint"]
                        }
                    },
                },
                "show_toast": False,
                "title": {
                    "translate": "goi_tinkerspack.advancement.root.title",
                    "fallback": "Tinkers Construct",
                },
            },
        },
    )

    _add(
        ctx,
        f"{root}/tree/item/universal_blueprint_obtain.json",
        {
            "parent": "goi_tinkerspack:tree/root",
            "criteria": {
                "get_universal_blueprint": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:barrier",
                            "components": {
                                "minecraft:custom_data": {
                                    "goi_item_type": "blueprint",
                                    "goi_blueprint_type": "universal",
                                }
                            },
                        }]
                    },
                }
            },
        },
    )

    _add(
        ctx,
        f"{root}/tree/item/moss_cobblestone_obtain.json",
        {
            "parent": "goi_tinkerspack:tree/root",
            "criteria": {
                "get_universal_blueprint": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:mossy_cobblestone"
                        }]
                    },
                }
            },
        },
    )

    _add(
        ctx,
        f"{root}/tree/material/wood.json",
        {
            "parent": "goi_tinkerspack:tree/item/universal_blueprint_obtain",
            "criteria": {
                "get_universal_blueprint": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:barrier",
                            "components": {
                                "minecraft:custom_data": {
                                    "goi_item_type": "blueprint",
                                    "goi_blueprint_type": "universal",
                                }
                            },
                        }]
                    },
                },
                "get_planks": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "#minecraft:planks"
                        }]
                    },
                },
            },
            "requirements": [["get_universal_blueprint", "get_planks"]],
        },
    )

    _add(
        ctx,
        f"{root}/tree/item/wood_pickaxe_head_obtain.json",
        {
            "parent": "goi_tinkerspack:tree/material/wood",
            "criteria": {
                "get_wood_pickaxe_head": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:test_block",
                            "components": {
                                "minecraft:custom_data": {
                                    "goi_item_type": "tool_part",
                                    "goi_tool_type": "pickaxe",
                                    "goi_part_type": "head",
                                    "goi_material": "wood",
                                }
                            },
                        }]
                    },
                }
            },
        },
    )

    _add(
        ctx,
        f"{root}/tree/item/wood_tool_binding_obtain.json",
        {
            "parent": "goi_tinkerspack:tree/material/wood",
            "criteria": {
                "get_wood_tool_binding": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:jigsaw",
                            "components": {
                                "minecraft:custom_data": {
                                    "goi_item_type": "tool_part",
                                    "goi_tool_type": "pickaxe",
                                    "goi_part_type": "binding",
                                    "goi_material": "wood",
                                }
                            },
                        }]
                    },
                }
            },
        },
    )

    _add(
        ctx,
        f"{root}/tree/item/wood_tool_handle_obtain.json",
        {
            "parent": "goi_tinkerspack:tree/material/wood",
            "criteria": {
                "get_wood_tool_handle": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:structure_block",
                            "components": {
                                "minecraft:custom_data": {
                                    "goi_item_type": "tool_part",
                                    "goi_tool_type": "pickaxe",
                                    "goi_part_type": "handle",
                                    "goi_material": "wood",
                                }
                            },
                        }]
                    },
                }
            },
        },
    )

    _add(
        ctx,
        f"{root}/recipes/unlock_universal_blueprint.json",
        {
            "criteria": {
                "get_paper": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:paper"
                        }]
                    },
                },
                "get_blue_dye": {
                    "trigger": "minecraft:inventory_changed",
                    "conditions": {
                        "items": [{
                            "items": "minecraft:blue_dye"
                        }]
                    },
                },
            },
            "requirements": [["get_paper", "get_blue_dye"]],
            "rewards": {
                "recipes":
                ["goi_tinkerspack:datapack_items/universal_blueprint"]
            },
        },
    )
