from __future__ import annotations

import json
import zipfile
from pathlib import Path
from typing import Any

from beet import BinaryFile, Context, JsonFile

LEGACY_EXCLUDED_DATA_PATHS = {
    "data/goi_tinkerspack/advancement/event/scraper_use_on_mossy.json",
    "data/goi_tinkerspack/advancement/event/scraped_moss_block.json",
    "data/goi_tinkerspack/advancement/event/infuse_moss_ball.json",
    "data/goi_tinkerspack/advancement/event/apply_magic_moss_ball.json",
    "data/goi_tinkerspack/function/event/scraper/use_on_mossy.mcfunction",
    "data/goi_tinkerspack/function/event/scrape/mossy_block.mcfunction",
    "data/goi_tinkerspack/function/event/scrape/drop_moss_ball.mcfunction",
    "data/goi_tinkerspack/function/event/modifier/infuse_moss_ball.mcfunction",
    "data/goi_tinkerspack/function/event/modifier/apply_magic_moss_ball.mcfunction",
    "data/goi_tinkerspack/function/tick/modifiers.mcfunction",
    "data/goi_tinkerspack/tags/block/scrapeable.json",
    "data/minecraft/tags/block/axe_scrape.json",
    "data/goi_tinkerspack/recipe/crystal_bench/siphon_moss_from_cobblestone.json",
    "data/goi_tinkerspack/recipe/crystal_bench/infuse_moss_ball_with_infused_gem.json",
}


def _merge_values(base: Any, incoming: Any) -> Any:
    if isinstance(base, dict) and isinstance(incoming, dict):
        out = dict(base)
        for k, v in incoming.items():
            out[k] = _merge_values(out[k], v) if k in out else v
        return out
    if isinstance(base, list) and isinstance(incoming, list):
        out = list(base)
        existing = {
            json.dumps(x, sort_keys=True, ensure_ascii=False)
            for x in out
        }
        for item in incoming:
            key = json.dumps(item, sort_keys=True, ensure_ascii=False)
            if key not in existing:
                out.append(item)
                existing.add(key)
        return out
    return incoming


def _is_tag_json(target: str) -> bool:
    normalized = target.replace("\\", "/")
    return "/tags/" in normalized


def _merge_json_into_store(
    store: dict,
    target: str,
    incoming: Any,
    *,
    deep_merge: bool = True,
) -> None:
    existing_file = store.get(target)
    if deep_merge and existing_file and hasattr(existing_file, "data"):
        merged = _merge_values(existing_file.data, incoming)
    else:
        merged = incoming
    store[target] = JsonFile(merged)


def _sanitize_incoming_json(target: str, incoming: Any) -> Any:
    # Prevent imported legacy modifier ticker from being reintroduced.
    if target == "data/minecraft/tags/function/tick.json":
        if isinstance(incoming, dict) and isinstance(incoming.get("values"), list):
            incoming = dict(incoming)
            incoming["values"] = [
                v for v in incoming["values"]
                if str(v) != "goi_tinkerspack:tick/modifiers"
            ]
    return incoming


def _merge_zip_namespace(
    *,
    zf: zipfile.ZipFile,
    store: dict,
    namespace_root: str,
) -> None:
    for info in sorted(zf.infolist(), key=lambda i: i.filename):
        if info.is_dir():
            continue

        name = info.filename
        p = Path(name)
        parts = list(p.parts)
        if namespace_root not in parts:
            continue

        root_index = parts.index(namespace_root)
        rel = Path(*parts[root_index + 1:])
        if len(rel.parts) < 2:
            continue

        target = f"{namespace_root}/{rel.as_posix()}"
        if namespace_root == "data" and target in LEGACY_EXCLUDED_DATA_PATHS:
            continue
        raw = zf.read(name)

        if p.suffix.lower() == ".json":
            incoming = json.loads(raw.decode("utf-8"))
            incoming = _sanitize_incoming_json(target, incoming)
            _merge_json_into_store(
                store,
                target,
                incoming,
                deep_merge=_is_tag_json(target),
            )
        else:
            store[target] = BinaryFile(raw)


def _should_skip_datapack_zip(zip_path: Path) -> bool:
    # The bookshelf suite introduces thousands of bs.* files that this
    # project doesn't use and users reported as unwanted output noise.
    name = zip_path.name.lower()
    return "bookshelf-suite" in name


def merge_import_zips(ctx: Context) -> None:
    """
    Merge external content from zip files in:
    - MCBeet/import/datapacks/*.zip  -> data/** merged into datapack
    - MCBeet/import/resourcepacks/*.zip -> assets/** merged into resourcepack

    Any .disabled files are ignored by only scanning *.zip.
    """
    project_root = Path(__file__).resolve().parent.parent
    roots = [
        project_root / "import",
        project_root / ".takealookatthis",
    ]

    for root in roots:
        if not root.exists():
            continue
        datapacks_dir = root / "datapacks"
        resourcepacks_dir = root / "resourcepacks"

        for zip_path in sorted(datapacks_dir.glob("*.zip")) if datapacks_dir.exists() else []:
            if _should_skip_datapack_zip(zip_path):
                continue
            with zipfile.ZipFile(zip_path, "r") as zf:
                _merge_zip_namespace(zf=zf, store=ctx.data.extra, namespace_root="data")

        for zip_path in sorted(resourcepacks_dir.glob("*.zip")) if resourcepacks_dir.exists() else []:
            with zipfile.ZipFile(zip_path, "r") as zf:
                _merge_zip_namespace(zf=zf, store=ctx.assets.extra, namespace_root="assets")


def merge_import_minecraft_jsons(ctx: Context) -> None:
    """
    Final pass merge for imported data/minecraft/*.json files.
    Use this after generators so vanilla namespace files (load/tick tags etc.)
    are always merged, not overwritten.
    """
    import_root = Path(__file__).resolve().parent.parent / "import"
    datapacks_dir = import_root / "datapacks"
    if not datapacks_dir.exists():
        return

    for zip_path in sorted(datapacks_dir.glob("*.zip")):
        if _should_skip_datapack_zip(zip_path):
            continue
        with zipfile.ZipFile(zip_path, "r") as zf:
            for info in sorted(zf.infolist(), key=lambda i: i.filename):
                if info.is_dir():
                    continue
                name = info.filename.replace("\\", "/")
                if not name.endswith(".json"):
                    continue
                if "data/minecraft/" not in name:
                    continue

                if name.startswith("data/minecraft/"):
                    target = name
                else:
                    parts = Path(name).parts
                    if "data" not in parts:
                        continue
                    idx = parts.index("data")
                    rel = Path(*parts[idx + 1:]).as_posix()
                    if not rel.startswith("minecraft/"):
                        continue
                    target = f"data/{rel}"

                incoming = json.loads(zf.read(info.filename).decode("utf-8"))
                incoming = _sanitize_incoming_json(target, incoming)
                _merge_json_into_store(
                    ctx.data.extra,
                    target,
                    incoming,
                    deep_merge=_is_tag_json(target),
                )
