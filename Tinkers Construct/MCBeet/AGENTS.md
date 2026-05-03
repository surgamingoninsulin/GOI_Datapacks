# Codex Repo Rules

These rules are mandatory for any Codex agent working in this repository.

## Hard rule

- Never create, edit, delete, or patch any file under `build/`.
- Treat `build/` as generated output only.

## Allowed edit locations

- `python/`
- `.sources/`
- `import/`
- project config/docs at repo root (for example `beet.yml`, `README.md`)

## Required workflow

1. Make changes only in source files.
2. Clean up old, redundant, or superseded code related to the change before building.
3. Regenerate outputs via the normal build command.
4. Verify results after regeneration.
5. If a requested fix appears only in `build/`, implement it in source so rebuild reproduces it.

## Build discipline

- Always run `beet build` at the end of a change set before reporting completion.
- Do not skip the final build after modifying project source/config files.

## Refusal rule

- If asked to directly modify `build/`, refuse and explain that the fix must be made in source files.
