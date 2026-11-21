# agentic-blueprint

My personal blueprint for new projects. Clone it to start a project with the
agentic layer included: instructions, safety, sandboxed agents, tasks, skills
and docs. The app itself is created afterwards with the stack's own tools.

**Status:** work in progress. I'm building it topic by topic to learn current
best practices. See [.blueprint/ROADMAP.md](.blueprint/ROADMAP.md) for where
it's going and [.blueprint/LEARNINGS.md](.blueprint/LEARNINGS.md) for every
decision and why it was made.

## Requirements

- [Claude Code](https://code.claude.com) (pi support is planned; shared parts live in `AGENTS.md` and `.agents/`)
- [mise](https://mise.jdx.dev) for tasks and tool versions
- [Docker Sandboxes](https://docs.docker.com/ai/sandboxes/) (`sbx`) for sandboxed agents

## Using it

Once: mark this repository as a template (GitHub → Settings → General).
Then, for each new project:

```sh
gh repo create my-app --private --template Schwub/agentic --clone
cd my-app && mise trust && mise run init   # project AGENTS.md, README, no .blueprint/
git push
mise run agent    # Claude Code in a sandbox, on a private clone
```

In the agent, run the kickoff skill, then the project-setup skill.

## Layout

| Path | What |
|---|---|
| `AGENTS.md` | Project instructions for agents, then my working agreements |
| `.agents/skills/` | Skills for any harness: kickoff, project-setup; linked from `.claude/skills/` |
| `.agents/guard.sh` | Blocks commands that break the Git rules; called by harness hooks |
| `.claude/settings.json` | Claude Code adapter: guard hook, `.env` read rules |
| `mise.toml` | Tasks and tool versions |
| `.github/workflows/check.yml` | CI: `mise run check` on every push and pull request |
| `docs/agents-md-guide.md` | How to write and maintain AGENTS.md |
| `.blueprint/` | Roadmap, decision log, research, templates; removed per project |
