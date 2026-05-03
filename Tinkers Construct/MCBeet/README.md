# MCBeet Project (GOI Tinkerspack)

This project generates your datapack/resourcepack content using **MCBeet** modules (not PowerShell/Python script outputs checked into pack folders manually).

## Shared Sources
Place shared files in:
- `MCBeet/.sources/pack.png`
- `MCBeet/.sources/README.md`

During build, both generated packs include these files at root:
- `pack.png`
- `README.md`

## Module Layout
- `project.py`  
  Entry point. Calls all generators in order.
- `recipe_macro.py`  
  Shared recipe builders/macros.
- `parts.py`  
  Generates blueprint, parts, and pickaxe recipe matrix.
- `advanements.py`  
  Generates advancements and advancement tree.
- `resourcepack.py`  
  Generates resourcepack JSON only (item models, selector items, lang). No images.
- `import.py`  
  Merges external datapack zip files from `MCBeet/import/*.zip` into generated `data/**`.

## Build
```powershell
cd MCBeet
pip install -r requirements.txt
beet build
```

Output goes to `MCBeet/build`.
Build also auto-deploys to Prism (configured in `beet.yml -> meta.prism_deploy`).

## Version Compatibility
- Targets support from `1.20.2` up to `26.1.x`.
- `pack.mcmeta` includes:
  - old-style `pack_format`
  - modern `min_format` / `max_format`
  - overlay entry for directory `26`

## Prism Auto Deploy
- Config key: `meta.prism_deploy.minecraft_root`
- Optional key: `meta.prism_deploy.world`
- If `world` is omitted, the newest world in `minecraft/saves` is used.
- Datapack deploy target: `<world>/datapacks`
- Resourcepack deploy target: `<minecraft_root>/resourcepacks`

## External Datapack Merge (`import`)
Drop datapacks into:
1. `MCBeet/import/*.zip`

During build, files are merged into generated `data/...`.

### Example
Incoming file:
`my_datapack.zip -> data/minecraft/tags/function/tick.json`

Generated target:
`data/minecraft/tags/function/tick.json`

Merge behavior:
- Objects: deep-merge by key
- Arrays: append unique entries
- Scalars: incoming overrides existing
- Non-JSON files: incoming file overrides existing target path
