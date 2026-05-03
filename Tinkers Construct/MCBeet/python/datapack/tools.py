from __future__ import annotations

from typing import Dict

from beet import Context, JsonFile

from python.recipe_macro import axe_recipe, pickaxe_recipe


def _repair_recipe(
    *,
    group: str,
    input_id: str,
    head_material: str,
) -> dict:
    repair_kit_item = {
        "wood": "minecraft:barrier",
        "stone": "minecraft:test_block",
        "bone": "minecraft:test_instance_block",
    }[head_material]
    return {
        "type": "minecraft:crafting_transmute",
        "category": "equipment",
        "group": group,
        "input": input_id,
        "material": repair_kit_item,
        "result": {
            "id": input_id,
            "components": {
                "minecraft:damage": 0
            }
        },
    }


def generate_tools(ctx: Context) -> None:
    repair_out = "data/goi_tinkerspack/recipe/repair"

    tool_recipes: Dict[str, dict] = {
        "wood_pickaxe": pickaxe_recipe("wood", "wood", "wood"),
        "stone_pickaxe": pickaxe_recipe("stone", "stone", "stone"),
        "bone_pickaxe": pickaxe_recipe("bone", "bone", "bone"),
        "wood_axe": axe_recipe("wood", "wood", "wood"),
        "stone_axe": axe_recipe("stone", "stone", "stone"),
        "bone_axe": axe_recipe("bone", "bone", "bone"),
    }

    for recipe_name, recipe in tool_recipes.items():
        ctx.data.extra[f"data/goi_tinkerspack/recipe/tool/{recipe_name}.json"] = JsonFile(recipe)

    # Repair recipes: only matching repair-kit material can repair tools
    # with the same head material.
    ctx.data.extra[f"{repair_out}/repair_wood_pickaxe.json"] = JsonFile(
        _repair_recipe(
            group="goi_tinkerspack:repair_pickaxe",
            input_id="minecraft:stone_pickaxe",
            head_material="wood",
        ))
    ctx.data.extra[f"{repair_out}/repair_stone_pickaxe.json"] = JsonFile(
        _repair_recipe(
            group="goi_tinkerspack:repair_pickaxe",
            input_id="minecraft:iron_pickaxe",
            head_material="stone",
        ))
    ctx.data.extra[f"{repair_out}/repair_bone_pickaxe.json"] = JsonFile(
        _repair_recipe(
            group="goi_tinkerspack:repair_pickaxe",
            input_id="minecraft:wooden_pickaxe",
            head_material="bone",
        ))

    ctx.data.extra[f"{repair_out}/repair_wood_axe.json"] = JsonFile(
        _repair_recipe(
            group="goi_tinkerspack:repair_axe",
            input_id="minecraft:wooden_axe",
            head_material="wood",
        ))
    ctx.data.extra[f"{repair_out}/repair_stone_axe.json"] = JsonFile(
        _repair_recipe(
            group="goi_tinkerspack:repair_axe",
            input_id="minecraft:stone_axe",
            head_material="stone",
        ))
    ctx.data.extra[f"{repair_out}/repair_bone_axe.json"] = JsonFile(
        _repair_recipe(
            group="goi_tinkerspack:repair_axe",
            input_id="minecraft:iron_axe",
            head_material="bone",
        ))
