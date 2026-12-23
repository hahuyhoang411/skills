#!/bin/sh
# Build dist/<name>.zip for every plugin in plugins/. Run from repo root.
# Each zip is hybrid: the skill layout at its root, plus the plugin layout (manifests + skills/<name>/).
set -e
python3 - <<'PY'
import json, pathlib, re, sys
market = {p["name"]: p.get("version") for p in json.load(open(".claude-plugin/marketplace.json"))["plugins"]}
for plugin in sorted(pathlib.Path("plugins").iterdir()):
    name = plugin.name
    files = [plugin / "plugin.json", plugin / ".claude-plugin/plugin.json", plugin / ".codex-plugin/plugin.json"]
    v = {str(f): json.load(open(f))["version"] for f in files}
    v["marketplace.json"] = market.get(name)
    if len(set(v.values())) != 1:
        sys.exit(f"{name}: version mismatch: {v}")
    fm = re.match(r"^---\n(.*?)\n---\n", open(f"skills/{name}/SKILL.md").read(), re.S).group(1)
    try:
        import yaml; d = yaml.safe_load(fm); assert d["name"] and d["description"]
    except ImportError:
        bad = [l for l in fm.splitlines() if l.partition(":")[2].strip()[:1] not in ("", '"', "'", "|", ">") and ": " in l.partition(":")[2]]
        assert not bad, f"{name}: unquoted ': ' in front matter (invalid YAML on ChatGPT): {bad}"
    print(f"{name} {v['marketplace.json']} | front matter ok")
PY
rm -rf dist && mkdir -p dist
find skills -name __pycache__ -prune -exec rm -rf {} +
T=$(mktemp -d)
for P in plugins/*/; do
  N=$(basename "$P")
  B="$T/$N"
  mkdir -p "$B/skills" "$B/.codex-plugin" "$B/.claude-plugin"
  cp -R "skills/$N/." "$B"/
  cp -R "skills/$N" "$B/skills/$N"
  cp "$P/plugin.json" "$B"/
  cp "$P/.codex-plugin/plugin.json" "$B/.codex-plugin/"
  cp "$P/.claude-plugin/plugin.json" "$B/.claude-plugin/"
  (cd "$T" && zip -qrX "$OLDPWD/dist/$N.zip" "$N" -x '*.DS_Store')
  echo "built dist/$N.zip"
done
# Gemini refuses skills that contain scripts, so its annotator is instructions plus the shared reading method.
mkdir -p "$T/annotator-gemini/references"
cp skills/annotator/references/gemini-skill.md "$T/annotator-gemini/SKILL.md"
cp skills/annotator/references/keshav-three-pass.md "$T/annotator-gemini/references/"
(cd "$T" && zip -qrX "$OLDPWD/dist/annotator-gemini.zip" annotator-gemini)
echo "built dist/annotator-gemini.zip"
rm -rf "$T"
