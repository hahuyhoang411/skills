# Skills

Ready-made instructions that teach an AI assistant to do one job well. They work in Claude, ChatGPT, Gemini and coding agents such as Claude Code and Codex.

| Skill | What it does | Download |
|---|---|---|
| [annotator](skills/annotator/README.md) | Highlights a PDF or saved web page with color-coded notes. | [annotator.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/annotator.zip) |
| [article-summary](skills/article-summary/README.md) | Turns an article or file into short numbered points. | [article-summary.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/article-summary.zip) |
| [daily-lesson](skills/daily-lesson/README.md) | Teaches you a few useful ideas, then quizzes you. | [daily-lesson.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/daily-lesson.zip) |
| [prompt-refiner](skills/prompt-refiner/README.md) | Turns a rough idea into a clear instruction for an AI. | [prompt-refiner.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/prompt-refiner.zip) |

Click a skill's name to see how to use it.

## Install

### Claude (website and apps)

1. Download the skill's `.zip` from the table.
2. Go to **Plugins → Add → Upload plugin** and choose the `.zip`.
3. Open a new chat and type `/` and the skill name, for example `/daily-lesson`.

### ChatGPT

1. Download the skill's `.zip` from the table.
2. Go to **Plugins → Add → Upload plugin archive** and choose the `.zip`. This needs a plan with Plugins.
3. Open a new chat and type `@` and the skill name, for example `@daily-lesson`.

### Gemini (website)

1. Download the skill's `.zip` from the table.
2. Go to [gemini.google.com/skills](https://gemini.google.com/skills), press **+**, then **Upload**, and choose the `.zip`. Press **Create**.
3. Open a new chat, type `@` and pick the skill.

For marking up a PDF, use [annotator-gemini.zip](https://github.com/hahuyhoang411/skills/raw/main/dist/annotator-gemini.zip) instead of `annotator`, because Gemini does not accept skills that contain code. Attach your PDF, type `@annotator-gemini annotate this`, and when Gemini answers, reply `make the PDF`. It works on PDFs only, not saved web pages.

### Coding agents (for developers)

Claude Code:

```
/plugin marketplace add hahuyhoang411/skills
/plugin install daily-lesson@hahuyhoang411-skills
```

Codex, Cursor and others (needs Node.js):

```
npx skills add hahuyhoang411/skills
```

## Update

- **Claude:** upload the new `.zip`.
- **ChatGPT:** open the plugin, choose **Upload new version**, then pick the new `.zip`.
- **Gemini:** delete the old skill, then upload the new `.zip`.
- **Claude Code:** run `/plugin marketplace update hahuyhoang411-skills`, then `/plugin update <skill>@hahuyhoang411-skills`, then restart.
- **npx:** run the install command again.

## License

[MIT](LICENSE). Want to change or add a skill? See [MAINTAINING.md](MAINTAINING.md).
