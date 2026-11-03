# Roadmap

Goal: state-of-the-art templates for a reusable agentic workflow.
Main purpose: learning. Decisions and lessons go in LEARNINGS.md.

## Topics

- [x] 0. Kickoff: repo purpose, name, structure, README, LEARNINGS.md
- [x] 1. Context & instructions: AGENTS.md template, global vs project,
        what belongs in it, how it grows
- [ ] 2. Harness & safety: Claude Code vs pi, models & cost, permissions,
        sandboxing, secrets, integrations (MCP vs CLI); hooks that enforce
        the git rules from personal/AGENTS.md
- [ ] 3. Workflow loop: explore → plan → implement → verify → review;
        skills, prompts, subagents; git & PR flow; codebase health:
        review pass per change, architecture-review skill (proposes
        refactorings), intended architecture in docs/architecture.md,
        linters and dead-code checks in pre-commit/CI; first skill:
        project-setup (detect → ask what it can't detect → draft AGENTS.md
        from project/ template + GUIDE → I review → docs/architecture.md stub);
        instruction evals: headless agents (claude -p, codex exec, pi -p)
        on a throwaway test repo, one scenario per rule, checked by script,
        several runs each (check `claude plugin eval` before building our own)
- [ ] 4. Tasks & knowledge: Backlog.md vs Obsidian vs alternatives,
        agent memory across sessions; refactoring proposals become tasks
- [ ] 5. Terminal tools: parallel agents, worktrees, multiplexers,
        review tools, apps (e.g. hello-halo), unattended/scheduled agents
- [ ] 6. Packaging & reuse: how a project gets the workflow, how
        improvements flow back, publishing to GitHub; personal layer is
        installed per machine (also cloud/CI), never copied into projects
- [ ] 7. Pilot project: build something small with it, feed lessons back;
        note every line of personal/AGENTS.md an agent misreads or ignores

## Ongoing

- Record every decision and its reason in LEARNINGS.md
- Stay current: revisit topics when tools or practices change
- At each model upgrade: rerun the instruction evals with and without
  individual lines of personal/AGENTS.md; drop lines that no longer help

## Ideas for later

- Personas / specialist agents with their own tooling, e.g. a designer
  agent that always starts with wireframes and uses paper.design.
  To discuss and challenge (fits near Topic 3: skills, subagents).
