# Learnings

Decision log. One entry per decision: what we chose, why, what else
we considered, and what we learned. Newest at the bottom.

## 2026-11-03 · Topic 0 · Two layers: personal vs project
**Decision:** Keep personal setup and project templates clearly apart.
**Why:** Personal config (how I work, everywhere) lives in my home folder;
project config (how this project works, for anyone) lives in each repo.
They are installed differently and change for different reasons.
**Learned:** Mixing them is a common mistake: personal preferences leak
into shared repos, project rules end up global.

## 2026-11-03 · Topic 0 · Start with a plain ROADMAP.md, not a task tool
**Decision:** Track our topics in a plain markdown checklist.
**Why:** Choosing a task tool depends on Topics 1–3. Plain markdown
works with Backlog.md and Obsidian alike and locks nothing in.
**Alternatives:** Backlog.md now, Obsidian vault now (both premature).
**Learned:** Tasks (per project, structured) and knowledge (personal,
linked) are different problems and may need different tools.

## 2026-11-03 · Topic 0 · Grow the structure, don't plan it upfront
**Decision:** No empty folders. Each topic adds what it actually needs.
**Why:** Structure designed before use is usually wrong; structure that
grows from real needs stays small and understandable.

## 2026-11-03 · Topic 0 · Roadmap gaps added
**Decision:** Added verification, security & sandboxing, integrations
(MCP vs CLI) and packaging & reuse to the roadmap.
**Why:** Verification is the most important practice for agents (give
them a way to check their own work). The rest are needed for a workflow
that is safe and reusable in any project.
