from __future__ import annotations

from beet import Context, JsonFile, TextFile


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


def generate_events(ctx: Context) -> None:
    # Internal objective setup.
    _merge_function_tag(
        ctx,
        "data/minecraft/tags/function/load.json",
        ["goi_tinkerspack:load/objectives"],
    )
    ctx.data.extra[
        "data/goi_tinkerspack/function/load/objectives.mcfunction"] = TextFile(
            "\n".join([
                "scoreboard objectives add goi_debug dummy",
            ]))
    ctx.data.extra["data/goi_tinkerspack/predicate/player/sneaking.json"] = JsonFile(
        {
            "condition": "minecraft:entity_properties",
            "entity": "this",
            "predicate": {
                "flags": {
                    "is_sneaking": True
                }
            },
        })

    ctx.data.extra["data/goi_tinkerspack/function/debug/toggle.mcfunction"] = TextFile(
        "\n".join([
            "execute if score @s goi_debug matches 0 run scoreboard players set @s goi_debug 1",
            "execute if score @s goi_debug matches 1 run tellraw @s {\"text\":\"[GOI DEBUG] Enabled\",\"color\":\"green\"}",
            "execute if score @s goi_debug matches 1 run return 0",
            "scoreboard players set @s goi_debug 0",
            "tellraw @s {\"text\":\"[GOI DEBUG] Disabled\",\"color\":\"red\"}",
        ]))
    ctx.data.extra["data/goi_tinkerspack/function/debug/status.mcfunction"] = TextFile(
        "\n".join([
            "scoreboard players add @s goi_debug 0",
            "tellraw @s [{\"text\":\"[GOI DEBUG] debug=\",\"color\":\"yellow\"},{\"score\":{\"name\":\"@s\",\"objective\":\"goi_debug\"}}]",
        ]))

    # Shared tick entrypoint for all event-style gameplay logic.
    _merge_function_tag(
        ctx,
        "data/minecraft/tags/function/tick.json",
        [
            "goi_tinkerspack:tick/broken_state",
            "goi_tinkerspack:tick/unbreakable",
        ],
    )

    # Broken tool handling.
    ctx.data.extra["data/goi_tinkerspack/function/tick/broken_state.mcfunction"] = TextFile(
        "\n".join([
            "tag @a remove goi_broken_state",
            'execute as @a if data entity @s SelectedItem{components:{"minecraft:damage":58,"minecraft:custom_data":{goi_item_type:"tool",goi_head_material:"wood"}}} run tag @s add goi_broken_state',
            'execute as @a if data entity @s SelectedItem{components:{"minecraft:damage":130,"minecraft:custom_data":{goi_item_type:"tool",goi_head_material:"stone"}}} run tag @s add goi_broken_state',
            'execute as @a if data entity @s SelectedItem{components:{"minecraft:damage":79,"minecraft:custom_data":{goi_item_type:"tool",goi_head_material:"bone"}}} run tag @s add goi_broken_state',
            "effect clear @a[tag=!goi_broken_state] minecraft:mining_fatigue",
            "effect give @a[tag=goi_broken_state] minecraft:mining_fatigue 2 4 true",
        ]))

    # Keep enchanted custom tools permanently at full durability.
    ctx.data.extra["data/goi_tinkerspack/function/tick/unbreakable.mcfunction"] = TextFile(
        "\n".join([
            'execute as @a if data entity @s SelectedItem{components:{"minecraft:custom_data":{goi_item_type:"tool"},"minecraft:enchantments":{"goi_tinkerspack:unbreakable":1}}} run item modify entity @s weapon.mainhand goi_tinkerspack:modifier/unbreakable_full_durability',
        ]))
