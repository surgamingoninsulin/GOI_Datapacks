# Skill: Safe Source-Only Editing

Purpose: enforce source-only edits in this project.

## Mandatory constraints

- NEVER modify `build/**`.
- ONLY modify source/config files.
- Regenerate `build/` from source changes.

## Steps

1. Identify source-of-truth file.
2. Apply fix in source.
3. Clean up old, redundant, or superseded code related to the change.
4. Run project build/generation flow.
5. Validate generated output.

## Do not do

- No hotfixes in generated files.
- No direct patching under `build/`.

## Required finish

- Always run `beet build` after changing project files and before finishing.
