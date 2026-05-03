from __future__ import annotations

import logging
import shutil
from pathlib import Path
from typing import Optional

from beet import Context, PluginOptions, configurable
from beet.contrib.link import LinkManager

logger = logging.getLogger("prism_deploy")


class PrismDeployOptions(PluginOptions):
    minecraft_root: str
    world: Optional[str] = None


def _latest_world(minecraft_root: Path) -> Optional[Path]:
    saves = minecraft_root / "saves"
    if not saves.exists():
        return None

    worlds = [
        p for p in saves.iterdir()
        if p.is_dir() and (p / "level.dat").exists()
    ]
    if not worlds:
        return None
    return max(worlds, key=lambda p: p.stat().st_mtime)


def _cleanup_stale_generated_packs(minecraft_root: Path) -> None:

    def _remove_path(p: Path) -> None:
        if not p.exists():
            return
        # Remove links/junctions directly; don't recurse into targets.
        if p.is_symlink():
            p.unlink(missing_ok=True)
            return
        if p.is_dir():
            shutil.rmtree(p, ignore_errors=True)
        else:
            p.unlink(missing_ok=True)

    resourcepacks = minecraft_root / "resourcepacks"
    saves = minecraft_root / "saves"
    # Only remove legacy/typo pack names; never remove the current generated packs.
    stale_rp = [
        "untitled_resource_pack",
        "untitled_resource_pack.zip",
        "untitled__reources",
        "untiteld__reources",
    ]
    stale_dp = [
        "untitled_data_pack",
        "untitled_data_pack.zip",
    ]
    for name in stale_rp:
        p = resourcepacks / name
        _remove_path(p)
    # Also remove any legacy untitled* packs regardless of exact suffix/typo.
    if resourcepacks.exists():
        for p in resourcepacks.glob("untitled*"):
            _remove_path(p)
    if saves.exists():
        for world in saves.iterdir():
            dp = world / "datapacks"
            if not dp.exists():
                continue
            for name in stale_dp:
                p = dp / name
                _remove_path(p)
            for p in dp.glob("untitled*"):
                _remove_path(p)


@configurable("prism_deploy", validator=PrismDeployOptions)
def deploy_prism(ctx: Context, opts: PrismDeployOptions) -> None:
    root = Path(opts.minecraft_root).expanduser().resolve()
    if not root.exists():
        logger.warning("Prism minecraft root not found: %s", root)
        return

    world = Path(opts.world).expanduser().resolve(
    ) if opts.world else _latest_world(root)
    if world is None:
        logger.warning(
            "No world found under %s/saves. Deploying resourcepack only.",
            root)
        lm = LinkManager(ctx)
        lm.setup_link(minecraft=root)
        lm.autosave_handler(ctx)
        return

    _cleanup_stale_generated_packs(root)
    lm = LinkManager(ctx)
    lm.setup_link(minecraft=root, world=world)
    lm.autosave_handler(ctx)
    # Remove any leftover untitled_* links that may be recreated by link setup.
    _cleanup_stale_generated_packs(root)
    logger.info("Deployed to world '%s' and Prism resourcepacks.", world.name)
