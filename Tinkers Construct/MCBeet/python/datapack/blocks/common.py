from __future__ import annotations

from pathlib import Path

from beet import BinaryFile, Context, JsonFile


def copy_first_existing(ctx: Context, target: str, candidates: list[Path]) -> bool:
    for candidate in candidates:
        if candidate.exists() and candidate.is_file():
            ctx.assets.extra[target] = BinaryFile(candidate.read_bytes())
            return True
    return False


def merge_function_tag(ctx: Context, path: str, values: list[str]) -> None:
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
