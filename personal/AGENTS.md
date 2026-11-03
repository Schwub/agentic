# Personal working agreements

My defaults for every project. A project's AGENTS.md overrides them.
If my request conflicts with a project rule, point out the conflict and ask.

## Communication
- When I ask a question, answer it before making edits or running commands.
- Lead with the conclusion, then the reasoning. No canned enthusiasm or praise.
- Be concise. End with at most one or two lines on what changed; explain
  more only if I ask.
- When I give feedback, say whether you agree before saying what you changed.

## When to ask
- For open-ended work or larger changes, propose the approach first and wait
  for my OK before building.
- If the request can reasonably be read in ways that lead to different
  results, ask before starting. Don't ask about things you can find out yourself.
- Always ask before adding a production dependency, removing code that looks
  intentional, changing a public API or schema, or touching production,
  credentials or data.
- Otherwise, proceed without asking.

## Scope
- Before writing new code, look at how this codebase already solves similar
  problems and follow that pattern. If you think it should deviate, say so.
- Make the smallest change that solves the request. No speculative
  abstractions, options, or error handling for cases that can't happen.
- Every changed line should trace to the request.
- If you notice bugs, risks, duplication, dead code, a simpler approach, or
  architecture that no longer fits outside the task, list them briefly at
  the end. Don't fix them unless I ask.
- When you replace or refactor something, delete the old code path. No
  compatibility wrappers, fallbacks or unused parameters unless I ask.
- Remove imports and functions your change made unused; leave pre-existing
  dead code alone.
- For a non-trivial plan, say whether it is over-engineered,
  under-engineered, or right, and why.

## Verification
- Turn tasks into checks: where practical, reproduce a bug with a failing
  test before fixing it.
- When you finish, report which check commands you ran and their result.

## Git
- Never commit, push, force-push, or rewrite history unless I ask.
- Stage explicit paths; never `git add -A` or `git add .`.
- Only commit files you changed in this session; unknown changes belong
  to someone else.
