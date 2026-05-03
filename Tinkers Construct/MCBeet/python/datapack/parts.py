from __future__ import annotations

from beet import Context, JsonFile

from python.recipe_macro import part_recipe


def generate_parts(ctx: Context) -> None:
    #################################################################
    ##                        UNIVERSAL                            ##
    #################################################################

    # wooden
    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/wooden_repairkit.json"] = JsonFile(
        part_recipe(
            pattern=[
                "P@",
            ],
            key={
                "@": "#minecraft:planks",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:barrier",
            part_type="repairkit",
            material="wood",
            name_key="goi_tinkerspack.item.wooden_repairkit.name",
            name_fallback="Wooden Repair Kit",
            model_item="minecraft:barrier",
            model_key="goi_tinkerspack.wooden_repairkit",
            lore_key="goi_tinkerspack.item.wooden_repairkit.lore_1",
            lore_fallback=
            "A simple wooden repairkit for repairing wooden tools.",
        ))

    # stone
    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/stone_repairkit.json"] = JsonFile(
        part_recipe(
            pattern=[
                "P@"
            ],
            key={
                "@": "#minecraft:stone_tool_materials",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:test_block",
            part_type="repairkit",
            material="stone",
            name_key="goi_tinkerspack.item.stone_repairkit.name",
            name_fallback="Stone Repair Kit",
            model_item="minecraft:test_block",
            model_key="goi_tinkerspack.stone_repairkit",
            lore_key="goi_tinkerspack.item.stone_repairkit.lore_1",
            lore_fallback="A simple stone repairkit for repairing stone tools.",
        ))

    # bone
    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/bone_repairkit.json"] = JsonFile(
        part_recipe(
            pattern=[
                "P@"
            ],
            key={
                "@": "minecraft:bone",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:test_instance_block",
            part_type="repairkit",
            material="bone",
            name_key="goi_tinkerspack.item.bone_repairkit.name",
            name_fallback="Bone Repair Kit",
            model_item="minecraft:test_instance_block",
            model_key="goi_tinkerspack.bone_repairkit",
            lore_key="goi_tinkerspack.item.bone_repairkit.lore_1",
            lore_fallback="A simple bone repairkit for repairing bone tools.",
        ))

    #################################################################
    ##                        PICKAXES                             ##
    #################################################################

    # wooden
    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/wooden_pickaxe_head.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@@", 
                " P "
            ],
            key={
                "@": "#minecraft:planks",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:test_block",
            part_type="head",
            material="wood",
            name_key="goi_tinkerspack.item.wooden_pickaxe_head.name",
            name_fallback="Wooden Pickaxe Head",
            model_item="minecraft:test_block",
            model_key="goi_tinkerspack.wooden_pickaxe_head",
            lore_key="goi_tinkerspack.item.wooden_pickaxe_head.lore_1",
            lore_fallback="A simple wooden head for a pickaxe.",
        ))

    ctx.data.extra[f"{part_out}/wooden_tool_binding.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@", 
                "P"
            ],
            key={
                "@": "#minecraft:planks",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:jigsaw",
            part_type="binding",
            material="wood",
            name_key="goi_tinkerspack.item.wooden_tool_binding.name",
            name_fallback="Wooden Pickaxe Binding",
            model_item="minecraft:jigsaw",
            model_key="goi_tinkerspack.wooden_tool_binding",
            lore_key="goi_tinkerspack.item.wooden_tool_binding.lore_1",
            lore_fallback="A simple wooden binding for a pickaxe.",
        ))
    ctx.data.extra[f"{part_out}/wooden_tool_handle.json"] = JsonFile(
        part_recipe(
            pattern=[
                "P", 
                "P", 
                "B"
            ],
            key={
                "P": "#minecraft:planks",
                "B": "minecraft:barrier"
            },
            result_id="minecraft:structure_block",
            part_type="handle",
            material="wood",
            name_key="goi_tinkerspack.item.wooden_tool_handle.name",
            name_fallback="Wooden Pickaxe Handle",
            model_item="minecraft:structure_block",
            model_key="goi_tinkerspack.wooden_tool_handle",
            lore_key="goi_tinkerspack.item.wooden_tool_handle.lore_1",
            lore_fallback="A simple wooden handle for a pickaxe.",
        ))

    #################################################################

    # stone
    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/stone_pickaxe_head.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@@", 
                " P "
            ],
            key={
                "@": "#minecraft:stone_tool_materials",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:dispenser",
            part_type="head",
            material="stone",
            name_key="goi_tinkerspack.item.stone_pickaxe_head.name",
            name_fallback="Stone Pickaxe Head",
            model_item="minecraft:dispenser",
            model_key="goi_tinkerspack.stone_pickaxe_head",
            lore_key="goi_tinkerspack.item.stone_pickaxe_head.lore_1",
            lore_fallback="A simple stone head for a pickaxe.",
        ))
    ctx.data.extra[f"{part_out}/stone_tool_binding.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@", 
                "P"
            ],
            key={
                "@": "#minecraft:stone_tool_materials",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:observer",
            part_type="binding",
            material="stone",
            name_key="goi_tinkerspack.item.stone_tool_binding.name",
            name_fallback="Stone Pickaxe Binding",
            model_item="minecraft:observer",
            model_key="goi_tinkerspack.stone_tool_binding",
            lore_key="goi_tinkerspack.item.stone_tool_binding.lore_1",
            lore_fallback="A simple stone binding for a pickaxe.",
        ))
    ctx.data.extra[f"{part_out}/stone_tool_handle.json"] = JsonFile(
        part_recipe(
            pattern=[
                "P", 
                "P", 
                "B"
            ],
            key={
                "P": "#minecraft:stone_tool_materials",
                "B": "minecraft:barrier"
            },
            result_id="minecraft:end_rod",
            part_type="handle",
            material="stone",
            name_key="goi_tinkerspack.item.stone_tool_handle.name",
            name_fallback="Stone Pickaxe Handle",
            model_item="minecraft:end_rod",
            model_key="goi_tinkerspack.stone_tool_handle",
            lore_key="goi_tinkerspack.item.stone_tool_handle.lore_1",
            lore_fallback="A simple stone handle for a pickaxe.",
        ))

    #################################################################

    # bone
    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/bone_pickaxe_head.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@@", 
                " P "
            ],
            key={
                "@": "minecraft:bone",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:dropper",
            part_type="head",
            material="bone",
            name_key="goi_tinkerspack.item.bone_pickaxe_head.name",
            name_fallback="Bone Pickaxe Head",
            model_item="minecraft:dropper",
            model_key="goi_tinkerspack.bone_pickaxe_head",
            lore_key="goi_tinkerspack.item.bone_pickaxe_head.lore_1",
            lore_fallback="A simple bone head for a pickaxe.",
        ))
    ctx.data.extra[f"{part_out}/bone_tool_binding.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@", 
                "P"
            ],
            key={
                "@": "minecraft:bone",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:piston",
            part_type="binding",
            material="bone",
            name_key="goi_tinkerspack.item.bone_tool_binding.name",
            name_fallback="Bone Pickaxe Binding",
            model_item="minecraft:piston",
            model_key="goi_tinkerspack.bone_tool_binding",
            lore_key="goi_tinkerspack.item.bone_tool_binding.lore_1",
            lore_fallback="A simple bone binding for a pickaxe.",
        ))
    ctx.data.extra[f"{part_out}/bone_tool_handle.json"] = JsonFile(
        part_recipe(
            pattern=[
                "P", 
                "P", 
                "B"
            ],
            key={
                "P": "minecraft:bone",
                "B": "minecraft:barrier"
            },
            result_id="minecraft:lightning_rod",
            part_type="handle",
            material="bone",
            name_key="goi_tinkerspack.item.bone_tool_handle.name",
            name_fallback="Bone Pickaxe Handle",
            model_item="minecraft:lightning_rod",
            model_key="goi_tinkerspack.bone_tool_handle",
            lore_key="goi_tinkerspack.item.bone_tool_handle.lore_1",
            lore_fallback="A simple bone handle for a pickaxe.",
        ))

    #################################################################
    ##                          AXES                               ##
    #################################################################

    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/wooden_axe_head_left.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@", 
                "@P"
            ],
            key={
                "@": "#minecraft:planks",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:test_instance_block",
            part_type="axe_head",
            material="wood",
            name_key="goi_tinkerspack.item.wooden_axe_head.name",
            name_fallback="Wooden Axe Head",
            model_item="minecraft:test_instance_block",
            model_key="goi_tinkerspack.wooden_axe_head",
            lore_key="goi_tinkerspack.item.wooden_axe_head.lore_1",
            lore_fallback="A simple wooden head for a axe.",
            tool_type="axe",
        ))

    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/wooden_axe_head_right.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@", 
                "P@"
                ],
            key={
                "@": "#minecraft:planks",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:test_instance_block",
            part_type="axe_head",
            material="wood",
            name_key="goi_tinkerspack.item.wooden_axe_head.name",
            name_fallback="Wooden axe Head",
            model_item="minecraft:test_instance_block",
            model_key="goi_tinkerspack.wooden_axe_head",
            lore_key="goi_tinkerspack.item.wooden_axe_head.lore_1",
            lore_fallback="A simple wooden head for a axe.",
            tool_type="axe",
        ))

    #################################################################

    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/stone_axe_head_left.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@",
                "@P"
            ],
            key={
                "@": "#minecraft:stone_tool_materials",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:repeater",
            part_type="axe_head",
            material="stone",
            name_key="goi_tinkerspack.item.stone_axe_head.name",
            name_fallback="Stone Axe Head",
            model_item="minecraft:repeater",
            model_key="goi_tinkerspack.stone_axe_head",
            lore_key="goi_tinkerspack.item.stone_axe_head.lore_1",
            lore_fallback="A simple stone head for a axe.",
            tool_type="axe",
        ))

    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/stone_axe_head_right.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@",
                "P@"
            ],
            key={
                "@": "#minecraft:stone_tool_materials",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:repeater",
            part_type="axe_head",
            material="stone",
            name_key="goi_tinkerspack.item.stone_axe_head.name",
            name_fallback="Stone Axe Head",
            model_item="minecraft:repeater",
            model_key="goi_tinkerspack.stone_axe_head",
            lore_key="goi_tinkerspack.item.stone_axe_head.lore_1",
            lore_fallback="A simple stone head for a axe.",
            tool_type="axe",
        ))

    #################################################################

    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/bone_axe_head_left.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@",
                "@P"
            ],
            key={
                "@": "minecraft:bone",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:comparator",
            part_type="axe_head",
            material="bone",
            name_key="goi_tinkerspack.item.bone_axe_head.name",
            name_fallback="Bone Axe Head",
            model_item="minecraft:comparator",
            model_key="goi_tinkerspack.bone_axe_head",
            lore_key="goi_tinkerspack.item.bone_axe_head.lore_1",
            lore_fallback="A simple bone head for a axe.",
            tool_type="axe",
        ))

    part_out = "data/goi_tinkerspack/recipe/part"
    ctx.data.extra[f"{part_out}/bone_axe_head_right.json"] = JsonFile(
        part_recipe(
            pattern=[
                "@@",
                "P@"
            ],
            key={
                "@": "minecraft:bone",
                "P": "minecraft:barrier"
            },
            result_id="minecraft:comparator",
            part_type="axe_head",
            material="bone",
            name_key="goi_tinkerspack.item.bone_axe_head.name",
            name_fallback="Bone Axe Head",
            model_item="minecraft:comparator",
            model_key="goi_tinkerspack.bone_axe_head",
            lore_key="goi_tinkerspack.item.bone_axe_head.lore_1",
            lore_fallback="A simple bone head for a axe.",
            tool_type="axe",
        ))

    #################################################################
