from __future__ import annotations

from typing import Any, Dict, List, Mapping, Sequence


def title_case(s: str) -> str:
    return s[:1].upper() + s[1:]


# Supported assembly families and their canonical part slots.
TOOL_SCHEMAS: Dict[str, tuple[str, ...]] = {
    "spear": (
        "spear_point",
        "spear_binding",
        "spear_shaft"
    ),
    "sword": (
        "sword_head",
        "sword_guard",
        "sword_handle"
    ),
    "pickaxe": (
        "pickaxe_head",
        "tool_binding",
        "tool_handle"
    ),
    "axe": (
        "axe_head",
        "tool_binding",
        "tool_handle"
    ),
    "shovel": (
        "shovel_head",
        "tool_binding",
        "tool_handle"
    ),
    "hoe": (
        "hoe_head",
        "tool_binding",
        "tool_handle"
    ),
    "bow": (
        "bow_limb_left",
        "bow_limb_right",
        "bow_string"
    ),
    "crossbow": (
        "crossbow_limb_left",
        "crossbow_limb_right",
        "crossbow_string",
        "crossbow_base"
    ),
    "arrow": (
        "arrow_head",
        "arrow_shaft",
        "arrow_nock"
    )
}

# Alias support for typo/backward compatibility and legacy naming.
PART_ALIASES: Dict[str, str] = {
    "swotd_head": "sword_head",
    "binding": "tool_binding",
    "handle": "tool_handle"
}

# Default pattern for each family; callers can override per recipe.
DEFAULT_PATTERNS: Dict[str, List[str]] = {
    "spear": [
        "H",
        "S",
        "S"
    ],
    "sword": [
        "B",
        "G",
        "#"
    ],
    "pickaxe": [
        "H",
        "B",
        "#"
    ],
    "axe": [
        "H",
        "B",
        "#"
    ],
    "shovel": [
        "H",
        "B",
        "#"
    ],
    "hoe": [
        "H",
        "B",
        "#"
    ],
    "bow": [
        "LPR",
        "PSP",
        " P "
    ],
    "crossbow": [
        "LPR",
        "PSP",
        " P "
    ],
    "arrow": [
        "T",
        "S",
        "N"
    ]
}

DEFAULT_KEY_SYMBOLS: Dict[str, List[str]] = {
    "spear": ["H", "S", "S"],
    "sword": ["B", "G", "#"],
    "pickaxe": ["H", "B", "#"],
    "axe": ["H", "B", "#"],
    "shovel": ["H", "B", "#"],
    "hoe": ["H", "B", "#"],
    "bow": ["L", "R", "S"],
    "crossbow": ["L", "R", "S", "P"],
    "arrow": ["T", "S", "N"]
}

DEFAULT_EXTRA_KEY_INGREDIENTS: Dict[str, Dict[str, str]] = {
    "bow": {"P": "#minecraft:planks"},
    "crossbow": {"P": "#minecraft:planks"},
}

TOOL_PRESETS: Dict[str, Dict[str, Any]] = {
    "pickaxe": {
        "pattern": ["H", "B", "#"],
        "key_symbols": ["H", "B", "#"],
        "variant_slot_names": {
            "tool_binding": "tool_binding",
            "tool_handle": "tool_handle"
        },
        "material_key_aliases": {
            "pickaxe_head": "head",
            "tool_binding": "binding",
            "tool_handle": "handle"
        },
    },
    "axe": {
        "pattern": ["H", "B", "#"],
        "key_symbols": ["H", "B", "#"],
        "variant_slot_names": {
            "tool_binding": "tool_binding",
            "tool_handle": "tool_handle"
        },
        "material_key_aliases": {
            "axe_head": "head",
            "tool_binding": "binding",
            "tool_handle": "handle"
        },
    },
}


def part_recipe(
    *,
    pattern: List[str],
    key: Dict[str, Any],
    result_id: str,
    part_type: str,
    material: str,
    name_key: str,
    name_fallback: str,
    model_item: str,
    model_key: str,
    lore_key: str,
    lore_fallback: str,
    tool_type: str = "pickaxe",
) -> Dict[str, Any]:
    return {
        "type": "minecraft:crafting_shaped",
        "category": "misc",
        "pattern": pattern,
        "key": key,
        "result": {
            "id": result_id,
            "components": {
                "minecraft:item_name": {
                    "translate": name_key,
                    "fallback": name_fallback,
                    "color": "white",
                    "bold": False,
                },
                "minecraft:enchantment_glint_override":
                False,
                "minecraft:rarity":
                "common",
                "minecraft:max_stack_size":
                64,
                "minecraft:custom_data": {
                    "goi_item_type": "tool_part",
                    "goi_tool_type": tool_type,
                    "goi_part_type": part_type,
                    "goi_material": material,
                    "smithed": {
                        "ignore": {
                            "functionality": 1,
                            "crafting": 1
                        }
                    },
                },
                "minecraft:item_model":
                model_item,
                "minecraft:custom_model_data": {
                    "strings": [model_key]
                },
                "minecraft:lore": [
                    {
                        "translate": lore_key,
                        "fallback": lore_fallback
                    },
                ]
            }
        }
    }


def _normalize_slot(slot: str) -> str:
    return PART_ALIASES.get(slot, slot)


def _normalize_part_map(parts: Mapping[str, str]) -> Dict[str, str]:
    normalized: Dict[str, str] = {}
    for slot, material in parts.items():
        normalized[_normalize_slot(slot)] = material
    return normalized


def _validate_parts_against_schema(tool_type: str,
                                   normalized_parts: Mapping[str, str],
                                   required_slots: Sequence[str]) -> None:
    missing = [s for s in required_slots if s not in normalized_parts]
    if missing:
        raise ValueError(
            f"Missing required parts for {tool_type}: {missing}. "
            f"Expected exactly: {list(required_slots)}")
    extra = [s for s in normalized_parts if s not in required_slots]
    if extra:
        raise ValueError(
            f"Unexpected part slots for {tool_type}: {extra}. "
            f"Expected exactly: {list(required_slots)}")


def _validate_pattern_symbols(tool_type: str, pattern: Sequence[str],
                              key_payload: Mapping[str, Any]) -> None:
    used_symbols = {symbol for row in pattern for symbol in row if symbol != " "}
    missing_from_key = sorted(s for s in used_symbols if s not in key_payload)
    if missing_from_key:
        raise ValueError(
            f"Pattern for {tool_type} references undefined key symbols: {missing_from_key}. "
            f"Available keys: {sorted(key_payload.keys())}")
    unused_keys = sorted(k for k in key_payload if k not in used_symbols)
    if unused_keys:
        raise ValueError(
            f"Key contains unused symbols for {tool_type}: {unused_keys}. "
            f"Pattern uses: {sorted(used_symbols)}")


def _ingredient_payload(item_id: str, ingredient_mode: str) -> Any:
    # Future-proofing for 26.1 / 26.2+ style shifts:
    # - "string" keeps maximal compatibility with strict parsers.
    # - "item_object" emits {"item": "..."} when object ingredients are needed.
    if ingredient_mode == "string":
        return item_id
    if ingredient_mode == "item_object":
        return {"item": item_id}
    raise ValueError(f"Unsupported ingredient_mode: {ingredient_mode}")


def _display_name(tool_type: str, parts_order: Sequence[str],
                  parts: Mapping[str, str]) -> str:
    pieces = ", ".join(f"{title_case(parts[s])} {s.replace('_', ' ')}"
                       for s in parts_order)
    return f"{title_case(tool_type)} ({pieces})"


def assemble_tool_recipe(
    *,
    tool_type: str,
    parts: Mapping[str, str],
    part_item_map: Mapping[str, Mapping[str, str]],
    stats: Mapping[str, Any],
    result_id: str,
    group_material: str,
    category: str = "equipment",
    namespace: str = "goi_tinkerspack",
    pattern: Sequence[str] | None = None,
    key_symbols: Sequence[str] | None = None,
    ingredient_mode: str = "string",
    mining_tag: str | None = None,
    attribute_id_prefix: str | None = None,
    lore: str | None = None,
    variant_slot_names: Mapping[str, str] | None = None,
    material_key_aliases: Mapping[str, str] | None = None,
) -> Dict[str, Any]:
    if tool_type not in TOOL_SCHEMAS:
        raise ValueError(f"Unsupported tool_type: {tool_type}")

    required_slots = TOOL_SCHEMAS[tool_type]
    normalized_parts = _normalize_part_map(parts)

    _validate_parts_against_schema(tool_type, normalized_parts, required_slots)

    symbols = list(key_symbols or DEFAULT_KEY_SYMBOLS.get(tool_type, ["A", "B", "C", "D"]))
    if len(required_slots) > len(symbols):
        raise ValueError(
            f"Not enough key symbols for {tool_type} ({len(required_slots)} required)."
        )

    resolved_pattern = list(
        pattern) if pattern is not None else DEFAULT_PATTERNS[tool_type]
    slot_symbols = {slot: symbols[i] for i, slot in enumerate(required_slots)}

    key_payload: Dict[str, Any] = {}
    for slot in required_slots:
        mat = normalized_parts[slot]
        slot_map = part_item_map.get(slot)
        if slot_map is None:
            raise ValueError(f"Missing part_item_map entry for slot '{slot}'")
        if mat not in slot_map:
            raise ValueError(
                f"Missing material '{mat}' in part_item_map['{slot}']")
        key_payload[slot_symbols[slot]] = _ingredient_payload(
            slot_map[mat], ingredient_mode)

    for symbol, ingredient in DEFAULT_EXTRA_KEY_INGREDIENTS.get(tool_type, {}).items():
        key_payload[symbol] = _ingredient_payload(ingredient, ingredient_mode)
    _validate_pattern_symbols(tool_type, resolved_pattern, key_payload)

    slot_name_map = {
        slot:
        (variant_slot_names.get(slot, slot) if variant_slot_names else slot)
        for slot in required_slots
    }
    variant = "_".join(f"{normalized_parts[slot]}_{slot_name_map[slot]}"
                       for slot in required_slots)
    prefix = attribute_id_prefix or tool_type

    custom_data: Dict[str, Any] = {
        "goi_item_type": "tool",
        "goi_tool_type": tool_type,
        "goi_variant": variant,
        "goi_tier": stats["tier"],
        "smithed": {
            "ignore": {
                "functionality": 1,
                "crafting": 1
            }
        }
    }
    for slot in required_slots:
        material_key = material_key_aliases.get(
            slot, slot) if material_key_aliases else slot
        custom_data[f"goi_{material_key}_material"] = normalized_parts[slot]

    result_components: Dict[str, Any] = {
        "minecraft:item_name": {
            "translate": f"{namespace}.item.{variant}.name",
            "fallback": _display_name(tool_type, required_slots,
                                      normalized_parts),
            "color": "white",
            "bold": False
        },
        "minecraft:enchantment_glint_override":
        False,
        "minecraft:enchantments": {
            f"{namespace}:tinkers_lock": 1,
            f"{namespace}:broken_state": 1
        },
        "minecraft:custom_data":
        custom_data,
        "minecraft:item_model":
        "minecraft:knowledge_book",
        "minecraft:custom_model_data": {
            "strings": [f"{namespace}.{variant}"]
        },
        "minecraft:max_stack_size":
        1,
        "minecraft:max_damage":
        stats["max_damage"],
        "minecraft:damage":
        0,
        "minecraft:attribute_modifiers": [{
            "type": "minecraft:attack_damage",
            "id": f"{namespace}:{prefix}_attack_damage",
            "amount": stats["attack_damage"],
            "operation": "add_value",
            "slot": "mainhand"
        }, {
            "type": "minecraft:attack_speed",
            "id": f"{namespace}:{prefix}_attack_speed",
            "amount": stats["attack_speed"],
            "operation": "add_value",
            "slot": "mainhand"
        }],
        "minecraft:lore": [{
            "translate":
            f"{namespace}.item.{variant}.lore_1",
            "fallback":
            lore or ", ".join(f"{normalized_parts[s]} {s}"
                              for s in required_slots) + "."
        }]
    }

    if mining_tag is not None:
        result_components["minecraft:tool"] = {
            "default_mining_speed":
            1.0,
            "damage_per_block":
            1,
            "rules": [{
                "blocks": f"#minecraft:mineable/{mining_tag}",
                "correct_for_drops": True,
                "speed": stats["speed"],
            }]
        }

    return {
        "type": "minecraft:crafting_shaped",
        "category": category,
        "group": f"{namespace}:{group_material}_{tool_type}",
        "pattern": resolved_pattern,
        "key": key_payload,
        "result": {
            "id": result_id,
            "components": result_components
        }
    }


def pickaxe_recipe(head: str, binding: str, handle: str) -> Dict[str, Any]:
    # Backward-compatible wrapper over the generic assembly macro.
    stats = {
        "wood": {
            "tier": "wood",
            "max_damage": 59,
            "speed": 2.0,
            "attack_damage": 2.0,
            "attack_speed": -2.85
        },
        "stone": {
            "tier": "stone",
            "max_damage": 131,
            "speed": 4.0,
            "attack_damage": 3.0,
            "attack_speed": -2.35
        },
        "bone": {
            "tier": "bone",
            "max_damage": 80,
            "speed": 3.0,
            "attack_damage": 2.5,
            "attack_speed": -2.60
        }
    }[head]
    part_item_map = {
        "pickaxe_head": {
            "wood": "minecraft:test_block",
            "stone": "minecraft:dispenser",
            "bone": "minecraft:dropper"
        },
        "tool_binding": {
            "wood": "minecraft:jigsaw",
            "stone": "minecraft:observer",
            "bone": "minecraft:piston"
        },
        "tool_handle": {
            "wood": "minecraft:structure_block",
            "stone": "minecraft:end_rod",
            "bone": "minecraft:lightning_rod"
        }
    }
    preset = TOOL_PRESETS["pickaxe"]
    return assemble_tool_recipe(
        tool_type="pickaxe",
        parts={
            "pickaxe_head": head,
            "tool_binding": binding,
            "tool_handle": handle
        },
        part_item_map=part_item_map,
        stats=stats,
        result_id="minecraft:wooden_pickaxe",
        group_material=head,
        mining_tag="pickaxe",
        pattern=preset["pattern"],
        key_symbols=preset["key_symbols"],
        lore=f"{head} head, {binding} binding, {handle} handle.",
        variant_slot_names=preset["variant_slot_names"],
        material_key_aliases=preset["material_key_aliases"])


def axe_recipe(head: str, binding: str, handle: str) -> Dict[str, Any]:
    # Backward-compatible wrapper over the generic assembly macro.
    stats = {
        "wood": {
            "tier": "wood",
            "max_damage": 59,
            "speed": 2.0,
            "attack_damage": 6.0,
            "attack_speed": -3.1
        },
        "stone": {
            "tier": "stone",
            "max_damage": 131,
            "speed": 4.0,
            "attack_damage": 7.0,
            "attack_speed": -3.1
        },
        "bone": {
            "tier": "bone",
            "max_damage": 80,
            "speed": 3.0,
            "attack_damage": 6.5,
            "attack_speed": -3.1
        }
    }[head]
    part_item_map = {
        "axe_head": {
            "wood": "minecraft:test_instance_block",
            # Must stay unique vs pickaxe head materials, otherwise recipe
            # collisions can craft the wrong tool output.
            "stone": "minecraft:repeater",
            "bone": "minecraft:comparator"
        },
        "tool_binding": {
            "wood": "minecraft:jigsaw",
            "stone": "minecraft:observer",
            "bone": "minecraft:piston"
        },
        "tool_handle": {
            "wood": "minecraft:structure_block",
            "stone": "minecraft:end_rod",
            "bone": "minecraft:lightning_rod"
        }
    }
    preset = TOOL_PRESETS["axe"]
    result_item_map = {
        "wood": "minecraft:wooden_axe",
        "stone": "minecraft:stone_axe",
        # No vanilla bone axe item exists; use iron axe as distinct base item.
        "bone": "minecraft:iron_axe",
    }
    return assemble_tool_recipe(
        tool_type="axe",
        parts={
            "axe_head": head,
            "tool_binding": binding,
            "tool_handle": handle
        },
        part_item_map=part_item_map,
        stats=stats,
        result_id=result_item_map[head],
        group_material=head,
        mining_tag="axe",
        pattern=preset["pattern"],
        key_symbols=preset["key_symbols"],
        lore=f"{head} axe head, {binding} binding, {handle} handle.",
        variant_slot_names=preset["variant_slot_names"],
        material_key_aliases=preset["material_key_aliases"])
