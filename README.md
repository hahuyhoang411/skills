# Skills

Agent skills by [hahuyhoang411](https://github.com/hahuyhoang411). Each skill is a folder with a `SKILL.md` that an agent loads when the task fits. They work in Claude, ChatGPT, Claude Code, Codex and any agent that reads the Agent Skills format.

| Skill | What it does | Download |
|---|---|---|
| [annotator](skills/annotator/README.md) | Annotates a PDF or saved web page with Keshav's three-pass method and returns one color-coded copy. | [annotator.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/annotator.zip) |
| [article-summary](skills/article-summary/README.md) | Summarizes an article or file into a title and numbered one-sentence points. | [article-summary.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/article-summary.zip) |

Every skill writes in English by default. Ask for another language and it writes in that one.

## Install

### Claude (claude.ai, Desktop, mobile)

1. Download the skill's `.zip` from the table.
2. Go to **Plugins → Add → Upload plugin** and choose the `.zip`.
3. Open a new chat and type `/<skill>`, for example `/article-summary`.

### ChatGPT

1. Download the skill's `.zip` from the table.
2. Go to **Plugins → Add → Upload plugin archive** and choose the `.zip`. This needs a plan with Plugins.
3. Open a new chat and type `@<skill>`, for example `@article-summary`.

### Claude Code

```
/plugin marketplace add hahuyhoang411/skills
/plugin install article-summary@hahuyhoang411-skills
```

Replace `article-summary` with any skill name.

### Codex, Cursor and other agents

```
npx skills add hahuyhoang411/skills
```

This needs Node.js. The installer asks which skills to add.

### By hand

Copy a folder from `skills/` into your agent's skills directory.

## Update

Each skill has its own version. An old install keeps running until you update it.

| Platform | How to update |
|---|---|
| Claude | Upload the new `.zip`. |
| ChatGPT | Open the plugin, choose **Upload new version**, then pick the new `.zip`. |
| Claude Code | Run `/plugin marketplace update hahuyhoang411-skills`, then `/plugin update <skill>@hahuyhoang411-skills`, then restart. |
| npx | Rerun `npx skills add hahuyhoang411/skills`. |

## Maintain

- `skills/<name>/` holds the skill: `SKILL.md` and `README.md`.
- `plugins/<name>/` holds its manifests: `plugin.json`, `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json`.
- `.claude-plugin/marketplace.json` lists every plugin for Claude Code.
- To add a skill, create both folders and a marketplace entry.
- To release, set one `version` in the 3 manifests and the marketplace entry. Then run `sh scripts/build.sh` and commit `dist/`.
- To test, run `python tests/run_tests.py`. It needs pymupdf, pillow and pyyaml. Chromium is optional.

## License

[MIT](LICENSE)
