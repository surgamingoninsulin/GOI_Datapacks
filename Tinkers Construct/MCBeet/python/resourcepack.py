from __future__ import annotations

from beet import Context, JsonFile


def _add(ctx: Context, path: str, payload: dict) -> None:
    ctx.assets.extra[path] = JsonFile(payload)


def _item_texture(ctx: Context, *candidates: str) -> str:
    """
    Resolve an item texture path across subfolders.
    candidates are paths below textures/item without extension.
    """
    for candidate in candidates:
        key = f"assets/goi_tinkerspack/textures/item/{candidate}.png"
        if key in ctx.assets.extra:
            return f"goi_tinkerspack:item/{candidate}"
    return f"goi_tinkerspack:item/{candidates[0]}"


def _pickaxe_texture_for(ctx: Context, head: str, binding: str,
                         handle: str) -> str:
    tex_h = "wooden" if head == "wood" else head
    tex_b = "wood" if binding == "wood" else binding
    tex_t = "wood" if handle == "wood" else handle

    candidates = [
        f"{tex_h}_pickaxe_{tex_b}_binding_{tex_t}_handle",
        f"{tex_h}_pickaxe_{tex_h}_binding_{tex_h}_handle",
        "wooden_pickaxe_wood_binding_wood_handle",
    ]

    for name in candidates:
        key = f"assets/goi_tinkerspack/textures/item/pickaxe/{name}.png"
        if key in ctx.assets.extra:
            return f"goi_tinkerspack:item/pickaxe/{name}"

    # Last resort: return canonical expected path even if missing.
    return f"goi_tinkerspack:item/pickaxe/{candidates[0]}"


def _axe_texture_for(ctx: Context, head: str, binding: str,
                     handle: str) -> str:
    tex_h = "wooden" if head == "wood" else head
    tex_b = "wood" if binding == "wood" else binding
    tex_t = "wood" if handle == "wood" else handle
    candidates = [
        f"{head}_axe_head_{binding}_tool_binding_{handle}_tool_handle",
        f"{head}_axe_head_{binding}_pickaxe_binding_{handle}_pickaxe_handle",
        f"{tex_h}_axe_{tex_b}_binding_{tex_t}_handle",
        f"{tex_h}_axe_head_{tex_b}_tool_binding_{tex_t}_tool_handle",
        f"{tex_h}_axe_head_{tex_b}_pickaxe_binding_{tex_t}_pickaxe_handle",
        f"{head}_axe_head_{tex_b}_tool_binding_{tex_t}_tool_handle",
        f"{head}_axe_head_{tex_b}_pickaxe_binding_{tex_t}_pickaxe_handle",
        f"{tex_h}_axe_head_{tex_t}_tool_handle",
        f"{tex_h}_axe_head_{tex_b}_pickaxe_handle",
    ]
    for name in candidates:
        key = f"assets/goi_tinkerspack/textures/item/axe/{name}.png"
        if key in ctx.assets.extra:
            return f"goi_tinkerspack:item/axe/{name}"
    # Fallback to the one guaranteed axe texture until more variants are added.
    return "goi_tinkerspack:item/axe/wood_axe_head_wood_pickaxe_binding_wood_pickaxe_handle"


def generate_resourcepack(ctx: Context) -> None:
    # Models only, images come from .sources/assets copied by project.py.

    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/universal_blueprint.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/universal_blueprint"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/moss_ball.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/mossball"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/magic_moss_ball.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/modifiers/magic_mossball"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/wooden_repairkit.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/part/wooden_repair_kit"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/stone_repairkit.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/part/stone_repair_kit"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/bone_repairkit.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/part/bone_repair_kit"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/wood_pickaxe_head.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/wooden_pickaxe_head")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/wood_tool_binding.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/wooden_tool_binding")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/wood_tool_handle.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/wooden_tool_handle")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/wooden_axe_head.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0":
                _item_texture(
                    ctx,
                    "part/wooden_axe_head",
                    "part/wood_axe_head",
                    "axe/wooden_axe_head",
                    "axe/wooden_axe_head_wooden_tool_handle",
                )
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/wood_pickaxe_head_wood_tool_binding_wood_tool_handle.json",
        {
            "parent": "minecraft:item/handheld",
            "textures": {
                "layer0":
                "goi_tinkerspack:item/pickaxe/wooden_pickaxe_wood_binding_wood_handle"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/stone_axe_head.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0":
                _item_texture(
                    ctx,
                    "part/stone_axe_head",
                    "part/wood_axe_head",
                    "axe/stone_axe_head",
                    "axe/wooden_axe_head",
                )
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/bone_axe_head.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0":
                _item_texture(
                    ctx,
                    "part/bone_axe_head",
                    "part/wood_axe_head",
                    "axe/bone_axe_head",
                    "axe/wooden_axe_head",
                )
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/infused_gem.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/infused_gem"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/viridite_gem.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": "goi_tinkerspack:item/viridite_gem"
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/stone_pickaxe_head.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/stone_pickaxe_head")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/stone_tool_binding.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/stone_tool_binding")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/stone_tool_handle.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/stone_tool_handle")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/bone_pickaxe_head.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/bone_pickaxe_head")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/bone_tool_binding.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/bone_tool_binding")
            },
        },
    )
    _add(
        ctx,
        "assets/goi_tinkerspack/models/item/bone_tool_handle.json",
        {
            "parent": "minecraft:item/generated",
            "textures": {
                "layer0": _item_texture(ctx, "part/bone_tool_handle")
            },
        },
    )
    # Generate tool models for all pickaxe material combinations.
    for h in ("wood", "stone", "bone"):
        for b in ("wood", "stone", "bone"):
            for t in ("wood", "stone", "bone"):
                variant = f"{h}_pickaxe_head_{b}_tool_binding_{t}_tool_handle"
                texture = _pickaxe_texture_for(ctx, h, b, t)
                _add(
                    ctx,
                    f"assets/goi_tinkerspack/models/item/{variant}.json",
                    {
                        "parent": "minecraft:item/handheld",
                        "textures": {
                            "layer0": texture
                        }
                    },
                )
    # Full axe tools belong to axe subfolder textures.
    for h in ("wood", "stone", "bone"):
        for b in ("wood", "stone", "bone"):
            for t in ("wood", "stone", "bone"):
                variant = f"{h}_axe_head_{b}_tool_binding_{t}_tool_handle"
                texture = _axe_texture_for(ctx, h, b, t)
                _add(
                    ctx,
                    f"assets/goi_tinkerspack/models/item/{variant}.json",
                    {
                        "parent": "minecraft:item/handheld",
                        "textures": {
                            "layer0": texture
                        }
                    },
                )

    # Placeholder items like the main datapack/resourcepack setup.
    _add(
        ctx,
        "assets/minecraft/items/test_block.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.wooden_pickaxe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wood_pickaxe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.wooden_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wooden_axe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.stone_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_repairkit"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/test_block"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/jigsaw.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.wooden_tool_binding",
                        "model": {
                            "type": "minecraft:model",
                            "model":
                            "goi_tinkerspack:item/wood_tool_binding"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/jigsaw"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/structure_block.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.wooden_tool_handle",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wood_tool_handle"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/structure_block"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/dispenser.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.stone_pickaxe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_pickaxe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.stone_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_axe_head"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/dispenser"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/observer.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.stone_tool_binding",
                        "model": {
                            "type": "minecraft:model",
                            "model":
                            "goi_tinkerspack:item/stone_tool_binding"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/observer"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/end_rod.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.stone_tool_handle",
                        "model": {
                            "type": "minecraft:model",
                            "model":
                            "goi_tinkerspack:item/stone_tool_handle"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/end_rod"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/dropper.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.bone_pickaxe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_pickaxe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.bone_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_axe_head"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/dropper"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/piston.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.bone_tool_binding",
                        "model": {
                            "type": "minecraft:model",
                            "model":
                            "goi_tinkerspack:item/bone_tool_binding"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/piston_inventory"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/lightning_rod.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.bone_tool_handle",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_tool_handle"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:block/lightning_rod"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/knowledge_book.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    *[{
                        "when":
                        f"goi_tinkerspack.{h}_pickaxe_head_{b}_tool_binding_{t}_tool_handle",
                        "model": {
                            "type":
                            "minecraft:model",
                            "model":
                            f"goi_tinkerspack:item/{h}_pickaxe_head_{b}_tool_binding_{t}_tool_handle",
                        },
                    } for h in ("wood", "stone", "bone")
                      for b in ("wood", "stone", "bone")
                      for t in ("wood", "stone", "bone")],
                    *[{
                        "when":
                        f"goi_tinkerspack.{h}_axe_head_{b}_tool_binding_{t}_tool_handle",
                        "model": {
                            "type":
                            "minecraft:model",
                            "model":
                            f"goi_tinkerspack:item/{h}_axe_head_{b}_tool_binding_{t}_tool_handle",
                        },
                    } for h in ("wood", "stone", "bone")
                      for b in ("wood", "stone", "bone")
                      for t in ("wood", "stone", "bone")],
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/knowledge_book"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/barrier.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.universal_blueprint",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/universal_blueprint"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.wooden_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wooden_repairkit"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.stone_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_repairkit"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.bone_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_repairkit"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/barrier"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/test_instance_block.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.moss_ball",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/moss_ball"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.magic_moss_ball",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/magic_moss_ball"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.infused_gem",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/infused_gem"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.viridite_gem",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/viridite_gem"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.wooden_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wooden_axe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.wooden_axe_head_left",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wooden_axe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.wooden_axe_head_right",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/wooden_axe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.bone_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_repairkit"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.stone_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_axe_head"
                        },
                    },
                    {
                        "when": "goi_tinkerspack.bone_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_axe_head"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/test_instance_block"
                },
            }
        },
    )

    _add(
        ctx,
        "assets/minecraft/lang/en_us.json",
        {
            "goi_tinkerspack.item.wood_tool_binding.name":
            "Wood Pickaxe Binding",
            "goi_tinkerspack.item.wood_tool_binding.lore_1":
            "A simple wood binding for a pickaxe.",
            "goi_tinkerspack.item.wood_tool_handle.name":
            "Wood Pickaxe Handle",
            "goi_tinkerspack.item.wood_tool_handle.lore_1":
            "A simple wood handle for a pickaxe.",
            "goi_tinkerspack.item.wood_pickaxe_head_wood_tool_binding_wood_tool_handle.name":
            "Wood Pickaxe (Head + Binding + Handle)",
            "goi_tinkerspack.item.moss_ball.name":
            "Moss Ball",
            "goi_tinkerspack.item.moss_ball.lore_1":
            "Collected from scraped moss.",
            "goi_tinkerspack.item.magic_moss_ball.name":
            "Magic Moss Ball",
            "goi_tinkerspack.item.infused_gem.name":
            "Infused Gem",
            "goi_tinkerspack.item.viridite_gem.name":
            "Viridite Gem",
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/repeater.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.stone_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_axe_head"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/repeater"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/comparator.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.bone_axe_head",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_axe_head"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/comparator"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/structure_void.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.stone_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/stone_repairkit"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/structure_void"
                },
            }
        },
    )
    _add(
        ctx,
        "assets/minecraft/items/light.json",
        {
            "model": {
                "type":
                "minecraft:select",
                "property":
                "minecraft:custom_model_data",
                "cases": [
                    {
                        "when": "goi_tinkerspack.bone_repairkit",
                        "model": {
                            "type": "minecraft:model",
                            "model": "goi_tinkerspack:item/bone_repairkit"
                        },
                    },
                ],
                "fallback": {
                    "type": "minecraft:model",
                    "model": "minecraft:item/light"
                },
            }
        },
    )
