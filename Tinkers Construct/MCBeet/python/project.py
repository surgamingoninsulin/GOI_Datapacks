import importlib
import shutil
from pathlib import Path
from beet import BinaryFile, Context, JsonFile

from python.crystal_bench_recipe_macro import generate_crystal_bench_recipes
from python.repair_bench_recipe_macro import generate_repair_bench_recipes
from python.datapack.advanements import generate_advanements
from python.datapack.blocks import generate_blocks
from python.datapack.enchantments import generate_enchantments
from python.datapack.events import generate_events
from python.datapack.items import generate_items
from python.datapack.modifiers import generate_modifiers
from python.datapack.parts import generate_parts
from python.datapack.tools import generate_tools
from python.resourcepack import generate_resourcepack


def _import_source_assets(ctx: Context, sources_dir: Path) -> None:
    assets_root = sources_dir / "assets"
    if not assets_root.exists():
        return

    for src in assets_root.rglob("*"):
        if not src.is_file():
            continue
        rel = src.relative_to(assets_root).as_posix()
        # Backward compatibility for typo in existing source tree.
        rel = rel.replace("/textrures/",
                          "/textures/").replace("textrures/", "textures/")
        target = f"assets/{rel}"
        ctx.assets.extra[target] = BinaryFile(src.read_bytes())


def _clean_generated_outputs(project_root: Path) -> None:
    build_root = project_root / "build"
    for name in ("tinkers_construct_data_pack", "tinkers_construct_resource_pack"):
        target = build_root / name
        if target.exists():
            shutil.rmtree(target, ignore_errors=True)


def generate(ctx: Context) -> None:
    # Shared source files used for both generated packs.
    root = Path(__file__).resolve().parent.parent
    _clean_generated_outputs(root)
    sources = root / ".sources"
    source_icon = sources / "pack.png"
    source_readme = sources / "README.md"

    # Pack metadata: keep old format compatibility and modern min/max format range.
    ctx.data.mcmeta.data = {
        "id": "goi_tinkerspack_datapack",
        "pack": {
            "description": "GOI Tinkerspack Datapack (MC 1.21.11)",
            "pack_format": 94,
            "min_format": [94, 1],
            "max_format": [94, 1],
        },
        "filter": {
            "block": [
                {
                    "namespace": "minecraft",
                    "path": "recipe/.*_spear\\.json"
                },
                {
                    "namespace": "minecraft",
                    "path": "recipe/.*_sword\\.json"
                },
                {
                    "namespace": "minecraft",
                    "path": "recipe/.*_pickaxe\\.json"
                },
                {
                    "namespace": "minecraft",
                    "path": "recipe/.*_axe\\.json"
                },
                {
                    "namespace": "minecraft",
                    "path": "recipe/.*_shovel\\.json"
                },
                {
                    "namespace": "minecraft",
                    "path": "recipe/.*_hoe\\.json"
                },
            ]
        },
        "overlays": {
            "entries": [{
                "directory": "26",
                "min_format": [101, 1],
                "max_format": [101, 1],
            }]
        },
    }
    ctx.assets.mcmeta.data = {
        "id": "goi_tinkerspack_resourcepack",
        "pack": {
            "description": "GOI Tinkerspack Resourcepack (MC 1.21.11)",
            "pack_format": 75,
            "min_format": [75, 0],
            "max_format": [75, 0],
        },
        "overlays": {
            "entries": [{
                "directory": "26",
                "min_format": [84, 0],
                "max_format": [84, 0],
            }]
        },
    }
    if source_icon.exists():
        icon_bytes = source_icon.read_bytes()
        ctx.data.extra["pack.png"] = BinaryFile(icon_bytes)
        ctx.assets.extra["pack.png"] = BinaryFile(icon_bytes)

    _import_source_assets(ctx, sources)
    importlib.import_module("python.import").merge_import_zips(ctx)

    generate_items(ctx)
    generate_parts(ctx)
    generate_tools(ctx)
    generate_modifiers(ctx)
    generate_enchantments(ctx)
    generate_events(ctx)
    generate_advanements(ctx)
    generate_blocks(ctx, sources)
    generate_resourcepack(ctx)
    # Compatibility shim: some imported data_api predicates reference
    # data_api:tags/rarity/epic, which may be missing in certain versions.
    ctx.data.extra["data/data_api/predicate/tags/rarity/epic.json"] = JsonFile({
        "condition": "minecraft:any_of",
        "terms": [
            {
                "condition": "minecraft:entity_properties",
                "entity": "this",
                "predicate": {
                    "nbt": "{Item: {components: {\"minecraft:rarity\": \"epic\"}}}"
                }
            }
        ]
    })
    for key in list(ctx.data.extra.keys()):
        if key.startswith("data/goi_tinkerspack/recipe/flint/") and key.endswith(".json"):
            del ctx.data.extra[key]
    importlib.import_module("python.import").merge_import_minecraft_jsons(ctx)
    # Ensure our part recipes (including stone/bone axe heads) win over
    # imported packs that may still define older conflicting outputs.
    generate_parts(ctx)
    # Ensure our tool recipes win over imported packs that may ship older
    # conflicting recipe definitions.
    generate_tools(ctx)
    generate_modifiers(ctx)
    # Ensure our gameplay logic/enchantment definitions win over imported data.
    generate_enchantments(ctx)
    generate_events(ctx)
    generate_crystal_bench_recipes(ctx)
    generate_repair_bench_recipes(ctx)
    # Re-apply bench block definitions last so imported packs cannot
    # override surgoi model/id wiring.
    generate_blocks(ctx, sources)
    # Re-apply resourcepack model selectors last so imported assets cannot
    # override custom_model_data mappings (e.g. axe heads on dispenser/dropper).
    generate_resourcepack(ctx)

    # Final override: ensure moss ball and magic moss ball translations exist.
    lang_path = "assets/minecraft/lang/en_us.json"
    lang_data = {}
    lang_file = ctx.assets.extra.get(lang_path)
    if isinstance(lang_file, JsonFile) and isinstance(lang_file.data, dict):
        lang_data = dict(lang_file.data)
    lang_data.update({
        "goi_tinkerspack.item.moss_ball.name": "Moss Ball",
        "goi_tinkerspack.item.moss_ball.lore_1": "Collected from scraped moss.",
        "goi_tinkerspack.item.magic_moss_ball.name": "Magic Moss Ball",
    })
    ctx.assets.extra[lang_path] = JsonFile(lang_data)
