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


def _tool_infuse_line(tool_type: str) -> str:
    return (
        "execute store success score @s smithed.data "
        "if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input "
        f"recipe{{0:[{{Slot:0b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool\",goi_tool_type:\"{tool_type}\"}}}}}},{{Slot:2b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"modifier\",goi_modifier_type:\"magic_moss_ball\"}}}}}}]}} "
        "run item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.11"
    )


def _tool_infuse_line_alias(tool_type: str) -> str:
    return (
        "execute store success score @s smithed.data "
        "if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input "
        f"recipe{{0:[{{Slot:0b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool\",goi_tool_type:\"{tool_type}\"}}}}}},{{Slot:2b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"modifier\",goi_modifier_type:\"magic_moss\"}}}}}}]}} "
        "run item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.11"
    )


def _tool_infuse_line_typo_alias(tool_type: str) -> str:
    return (
        "execute store success score @s smithed.data "
        "if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input "
        f"recipe{{0:[{{Slot:0b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"tool\",goi_tool_type:\"{tool_type}\"}}}}}},{{Slot:2b,components:{{\"minecraft:custom_data\":{{goi_item_type:\"modifier\",goi_modifier_type:\"magic_mossbal\"}}}}}}]}} "
        "run item replace block ~ ~ ~ container.16 from block ~ ~ ~ container.11"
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


def generate_crystal_bench_recipes(ctx: Context) -> None:
    # Bench block/item models and crafting recipes are managed by
    # python.datapack.blocks.* (surgoi namespaces). Keep this module focused
    # on bench recipe logic only.

    # Keep left/right order fixed so gems always go in the second slot.
    ctx.data.extra[
        "data/smithed.crafter/function/v0.9.0/block/table/crafting/input/mirror.mcfunction"
    ] = TextFile("\n".join([
        "####################",
        "# Mirror disabled for Crystal Bench ordering",
        "####################",
    ]))

    _merge_function_tag(
        ctx,
        "data/smithed.crafter/tags/function/event/recipes.json",
        ["#smithed.crafter:recipes/shaped", "goi_tinkerspack:crystal_bench/recipes"],
    )

    lines: list[str] = []

    # Verdite recipe:
    # mossy_cobblestone + viridite_gem -> mossball
    lines.append(
        "execute store success score @s smithed.data if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,id:\"minecraft:mossy_cobblestone\"},{Slot:2b,components:{\"minecraft:custom_data\":{goi_item_type:\"infusion\",goi_infusion_type:\"viridite_gem\"}}}]} "
        "run item replace block ~ ~ ~ container.16 with minecraft:test_instance_block[minecraft:item_name={translate:\"goi_tinkerspack.item.moss_ball.name\",fallback:\"Moss Ball\",color:\"dark_green\",bold:0b},minecraft:custom_data={goi_item_type:\"modifier\",goi_modifier_type:\"moss_ball\",smithed:{ignore:{functionality:1b,crafting:1b}}},minecraft:item_model=\"minecraft:test_instance_block\",minecraft:custom_model_data={strings:[\"goi_tinkerspack.moss_ball\"]},minecraft:lore=[{translate:\"goi_tinkerspack.item.moss_ball.lore_1\",fallback:\"Collected from scraped moss.\"}]] 1"
    )

    # Infused recipe:
    # mossball + infused_gem -> magic_mossball
    lines.append(
        "execute store success score @s smithed.data if entity @s[scores={smithed.data=0}] "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"modifier\",goi_modifier_type:\"moss_ball\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_item_type:\"infusion\",goi_infusion_type:\"infused_gem\"}}}]} "
        "run item replace block ~ ~ ~ container.16 with minecraft:test_instance_block[minecraft:item_name={translate:\"goi_tinkerspack.item.magic_moss_ball.name\",fallback:\"Magic Moss Ball\",italic:0b},minecraft:custom_data={goi_item_type:\"modifier\",goi_modifier_type:\"magic_moss_ball\",smithed:{ignore:{functionality:1b,crafting:1b}}},minecraft:enchantment_glint_override=true,minecraft:enchantments={\"goi_tinkerspack:unbreakable\":1},minecraft:item_model=\"minecraft:test_instance_block\",minecraft:custom_model_data={strings:[\"goi_tinkerspack.magic_moss_ball\"]}] 1"
    )

    # Tool infusing recipes:
    # magic_mossball + <tool_type> -> fully unbreakable tool
    for tool_type in SUPPORTED_TOOL_TYPES:
        lines.append(_tool_infuse_line(tool_type))
        lines.append(_tool_infuse_line_alias(tool_type))
        lines.append(_tool_infuse_line_typo_alias(tool_type))
    lines.append(
        "execute if score @s smithed.data matches 1.. if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_modifier_type:\"magic_moss_ball\"}}}]} run data modify storage smithed.crafter:input flags append value \"consume_tools\""
    )
    lines.append(
        "execute if score @s smithed.data matches 1.. if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_modifier_type:\"magic_moss\"}}}]} run data modify storage smithed.crafter:input flags append value \"consume_tools\""
    )
    lines.append(
        "execute if score @s smithed.data matches 1.. if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_modifier_type:\"magic_mossbal\"}}}]} run data modify storage smithed.crafter:input flags append value \"consume_tools\""
    )
    lines.append(
        "execute if score @s smithed.data matches 1.. "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_modifier_type:\"magic_moss_ball\"}}}]} "
        "run item modify block ~ ~ ~ container.16 goi_tinkerspack:modifier/apply_unbreakable_enchant"
    )
    lines.append(
        "execute if score @s smithed.data matches 1.. "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_modifier_type:\"magic_moss\"}}}]} "
        "run item modify block ~ ~ ~ container.16 goi_tinkerspack:modifier/apply_unbreakable_enchant"
    )
    lines.append(
        "execute if score @s smithed.data matches 1.. "
        "if data entity @s equipment.head.components{\"minecraft:item_model\":\"surgoi.crystal_bench:table\"} "
        "if data storage smithed.crafter:input recipe{0:[{Slot:0b,components:{\"minecraft:custom_data\":{goi_item_type:\"tool\"}}},{Slot:2b,components:{\"minecraft:custom_data\":{goi_modifier_type:\"magic_mossbal\"}}}]} "
        "run item modify block ~ ~ ~ container.16 goi_tinkerspack:modifier/apply_unbreakable_enchant"
    )
    ctx.data.extra["data/goi_tinkerspack/function/crystal_bench/recipes.mcfunction"] = TextFile(
        "\n".join(lines)
    )
