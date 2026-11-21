# Roadmap

Goal: a personal project blueprint. Clone it to start a new project with the
agentic layer included; adapt it once the tech stack is known.
Main purpose: learning. Decisions and lessons go in LEARNINGS.md.

## Topics

- [x] 0. Kickoff: repo purpose, name, structure, README, LEARNINGS.md
- [x] 1. Context & instructions: AGENTS.md template, global vs project,
        what belongs in it, how it grows
- [ ] 2. Harness & safety: Claude Code as the only harness (pi dropped:
        subscription login isn't allowed in third-party tools); permissions,
        deny rules and hooks enforcing .claude/rules/working-agreements.md, sandboxing,
        secrets, models & cost, integrations (MCP vs CLI); Docker Sandboxes
        (sbx, clone mode) as the default for real tasks, a kit carrying the
        personal layer into the sandbox; `mise run agent` as the launcher
- [ ] 3. Workflow loop: explore → plan → implement → verify → review;
        skills, prompts, subagents; git & PR flow; codebase health:
        review pass per change, architecture-review skill (proposes
        refactorings; manual or scheduled → Topic 5), intended architecture in docs/architecture.md,
        linters and dead-code checks in pre-commit/CI; first skill:
        project-setup (detect → ask what it can't detect → draft AGENTS.md
        from .blueprint/templates/ + docs/agents-md-guide.md → I review → docs/architecture.md stub);
        instruction evals: headless agents (claude -p)
        on a throwaway test repo, one scenario per rule, checked by script,
        several runs each (check `claude plugin eval` before building our own);
        uniform project commands via mise tasks (`mise run test`, `mise run check`);
        CI (`mise run check` on every push) as the main quality gate
- [ ] 4. Tasks & knowledge: Backlog.md vs Obsidian vs alternatives,
        agent memory across sessions; refactoring proposals become tasks
- [ ] 5. Terminal tools: parallel agents, worktrees, multiplexers,
        review tools, apps (e.g. hello-halo), unattended/scheduled agents
- [ ] 6. Blueprint lifecycle: `mise run init` (fresh history, project name,
        remove .blueprint/), how improvements flow back (blueprint as git
        remote vs copier), publishing to GitHub; GitHub ruleset on main
        (PR only, CI required, no force-push/deletion) applied via `gh`;
        fine-grained token for sandboxes (contents + PRs, no Workflows/Admin); `mise bootstrap` for the host
        machine (packages, ~/.claude link), dry-run first, tested in a
        disposable sbx sandbox
- [ ] 7. Pilot project: clone the blueprint, create a Flutter app, feed lessons back;
        note every line of .claude/rules/working-agreements.md an agent misreads or ignores;
        Flutter app: verify Flutter on Linux arm64 in sbx (analyze, unit and
        widget tests, codegen); iOS/Android builds and device tests on the host;
        hands-on sbx checks: login persistence, .env visibility, kit loading

## Ongoing

- Record every decision and its reason in LEARNINGS.md
- Stay current: revisit topics when tools or practices change
- At each model upgrade: rerun the instruction evals with and without
  individual lines of .claude/rules/working-agreements.md; drop lines that no longer help

## Ideas for later

- Personas / specialist agents with their own tooling, e.g. a designer
  agent that always starts with wireframes and uses paper.design.
  To discuss and challenge (fits near Topic 3: skills, subagents).
