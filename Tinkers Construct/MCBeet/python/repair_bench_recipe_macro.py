from __future__ import annotations

from beet import Context, JsonFile, TextFile


SUPPORTED_TOOL_TYPES = (
    "spear",
    "sword",
    "pickaxe",
    "axe",
    "shovel",
    "hoe",
    "bow",
    "crossbow",
)


def _merge_function_tag(ctx: Context, path: str, values: list[str]) -> None:
    existing_values: list[str] = []
    existing = ctx.data.extra.get(path)
    if isinstance(existing, JsonFile):
        data = existing.data
        if isinstance(data, dict) and isinstance(data.get("values"), list):
            existing_values = [str(v) for v in data["values"]]
    merged = existing_values.copy()
    for value in values:
        if value not in merged:
            merged.append(value)
    ctx.data.extra[path] = JsonFile({"values": merged})


def _repair_kit_item(material: str) -> str:
    return {
        "wood": "minecraft:barrier",
        "stone": "minecraft:test_block",
        "bone": "minecraft:test_instance_block",
    }[material]


def _repair_tool_line(tool_type: str, material: str) -> str:
    kit_id = _repair_kit_item(material)
    return (
        "execute store success score @s smithed.data "
        "if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:damage\":0}}] "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:enchantments\":{\"goi_tinkerspack:unbreakable\":1}}}] "
        "if data storage smithed.crafter:input "
        f"recipe{{0:[{{Slot:0b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool\",goi_tool_type:\"{tool_type}\",goi_head_material:\"{material}\"}}}}}},{{Slot:2b,id:\"{kit_id}\",components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool_part\",goi_part_type:\"repairkit\",goi_material:\"{material}\"}}}}}}]}} "
        "run item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.11"
    )


def _repair_tool_line_head_type_alias(tool_type: str, material: str) -> str:
    kit_id = _repair_kit_item(material)
    return (
        "execute store success score @s smithed.data "
        "if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:damage\":0}}] "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:enchantments\":{\"goi_tinkerspack:unbreakable\":1}}}] "
        "if data storage smithed.crafter:input "
        f"recipe{{0:[{{Slot:0b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool\",goi_tool_type:\"{tool_type}\",goi_head_type:\"{material}\"}}}}}},{{Slot:2b,id:\"{kit_id}\",components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool_part\",goi_part_type:\"repairkit\",goi_material:\"{material}\"}}}}}}]}} "
        "run item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.11"
    )


def generate_repair_bench_recipes(ctx: Context) -> None:
    _merge_function_tag(
        ctx,
        "data/smithed.crafter/tags/function/event/recipes.json",
        ["#smithed.crafter:recipes/shaped", "goi_tinkerspack:repair_bench/recipes"],
    )

    repair_lines: list[str] = []
    repair_lines.append(
        "execute store success score @s smithed.data if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,item_tag:[\"#minecraft:planks\"]},{Slot:2b,id:\"minecraft:barrier\",components:{\"minecraft:custom_data\":{goi_item_type:\"blueprint\",goi_blueprint_type:\"universal\"}}}]} "
        "run item replace block ~ ~ ~ container.16 with minecraft:barrier[minecraft:item_name={translate:\"goi_tinkerspack.item.wooden_repairkit.name\",fallback:\"Wooden Repair Kit\",color:\"white\",bold:0b},minecraft:rarity=\"common\",minecraft:custom_data={goi_item_type:\"tool_part\",goi_tool_type:\"pickaxe\",goi_part_type:\"repairkit\",goi_material:\"wood\",smithed:{ignore:{functionality:1b,crafting:1b}}},minecraft:item_model=\"minecraft:barrier\",minecraft:custom_model_data={strings:[\"goi_tinkerspack.wooden_repairkit\"]}] 1"
    )
    repair_lines.append(
        "execute store success score @s smithed.data if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,item_tag:[\"#minecraft:stone_tool_materials\"]},{Slot:2b,id:\"minecraft:barrier\",components:{\"minecraft:custom_data\":{goi_item_type:\"blueprint\",goi_blueprint_type:\"universal\"}}}]} "
        "run item replace block ~ ~ ~ container.16 with minecraft:test_block[minecraft:item_name={translate:\"goi_tinkerspack.item.stone_repairkit.name\",fallback:\"Stone Repair Kit\",color:\"white\",bold:0b},minecraft:rarity=\"common\",minecraft:custom_data={goi_item_type:\"tool_part\",goi_tool_type:\"pickaxe\",goi_part_type:\"repairkit\",goi_material:\"stone\",smithed:{ignore:{functionality:1b,crafting:1b}}},minecraft:item_model=\"minecraft:test_block\",minecraft:custom_model_data={strings:[\"goi_tinkerspack.stone_repairkit\"]}] 1"
    )
    repair_lines.append(
        "execute store success score @s smithed.data if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,id:\"minecraft:bone\"},{Slot:2b,id:\"minecraft:barrier\",components:{\"minecraft:custom_data\":{goi_item_type:\"blueprint\",goi_blueprint_type:\"universal\"}}}]} "
        "run item replace block ~ ~ ~ container.16 with minecraft:test_instance_block[minecraft:item_name={translate:\"goi_tinkerspack.item.bone_repairkit.name\",fallback:\"Bone Repair Kit\",color:\"white\",bold:0b},minecraft:rarity=\"common\",minecraft:custom_data={goi_item_type:\"tool_part\",goi_tool_type:\"pickaxe\",goi_part_type:\"repairkit\",goi_material:\"bone\",smithed:{ignore:{functionality:1b,crafting:1b}}},minecraft:item_model=\"minecraft:test_instance_block\",minecraft:custom_model_data={strings:[\"goi_tinkerspack.bone_repairkit\"]}] 1"
    )

    for tool_type in SUPPORTED_TOOL_TYPES:
        for material in ("wood", "stone", "bone"):
            repair_lines.append(_repair_tool_line(tool_type, material))
            repair_lines.append(_repair_tool_line_head_type_alias(tool_type, material))

    repair_lines.append(
        "execute if score @s smithed.data matches 1.. "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:damage\":0}}] "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:enchantments\":{\"goi_tinkerspack:unbreakable\":1}}}] "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_part_type:\"repairkit\"}}}]} "
        "run data modify storage smithed.crafter:input flags append value \"consume_tools\""
    )
    repair_lines.append(
        "execute if score @s smithed.data matches 1.. "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.repair_bench:table\"} "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:damage\":0}}] "
        "unless data block ~ ~ ~ Items[{Slot:11b,components:{\"minecraft:enchantments\":{\"goi_tinkerspack:unbreakable\":1}}}] "
        "if data block ~ ~ ~ Items[{Slot:16b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}}] "
        "run item modify block ~ ~ ~ container.16 goi_tinkerspack:modifier/unbreakable_full_durability"
    )

    ctx.data.extra["data/goi_tinkerspack/function/repair_bench/recipes.mcfunction"] = TextFile(
        "\n".join(repair_lines)
    )
