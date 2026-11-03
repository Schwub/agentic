# agentic-blueprint

My personal blueprint for new projects. Clone it to start a project with the
agentic layer included: instructions, safety, sandboxed agents, tasks, skills
and docs. The app itself is created afterwards with the stack's own tools.

**Status:** work in progress. I'm building it topic by topic to learn current
best practices. See [.blueprint/ROADMAP.md](.blueprint/ROADMAP.md) for where
it's going and [.blueprint/LEARNINGS.md](.blueprint/LEARNINGS.md) for every
decision and why it was made.

## Requirements

- [Claude Code](https://code.claude.com)
- [mise](https://mise.jdx.dev) for tasks and tool versions
- [Docker Sandboxes](https://docs.docker.com/ai/sandboxes/) (`sbx`) for sandboxed agents

## Using it

```sh
git clone <this repo> my-app && cd my-app
mise run agent    # Claude Code in a sandbox, on a private clone
```

`mise run init` (fresh history, project name, removing `.blueprint/`) is
coming in Topic 6.

## Layout

| Path | What |
|---|---|
| `AGENTS.md` | Project instructions for agents |
| `.claude/rules/working-agreements.md` | My working agreements, loaded in every session |
| `mise.toml` | Tasks and tool versions |
| `docs/agents-md-guide.md` | How to write and maintain AGENTS.md |
| `.blueprint/` | Roadmap, decision log, research, templates; removed per project |
