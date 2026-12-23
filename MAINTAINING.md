# Maintaining

- `skills/<name>/` holds the skill: `SKILL.md` and `README.md`.
- `plugins/<name>/` holds its manifests: `plugin.json`, `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json`.
- `.claude-plugin/marketplace.json` lists every plugin for Claude Code.
- `skills/annotator/references/gemini-skill.md` is the script-free annotator for Gemini. `build.sh` zips it as `dist/annotator-gemini.zip`.
- To add a skill, create both folders, a marketplace entry and a row in the README table.
- To release, set one `version` in the 3 manifests and the marketplace entry. Then run `sh scripts/build.sh` and commit `dist/`.
- To test, run `python tests/run_tests.py`. It needs pymupdf, pillow and pyyaml. Chromium is optional.
