---
name: retro
description: Use only when I say "conduct a retro".
---

# Retro

Review one or more T3 Code threads and suggest changes to the agent's environment so future
threads go better. Only suggest. Don't change anything until I pick what to act on.

## Read the threads

1. Pick the threads. Default to the current one (`$T3CODE_THREAD_ID`). If I give a thread link or
   id, use that. If I ask for a batch, such as "the last 20 threads", list T3's threads newest first
   across all projects, unless I name a project. Count only top-level threads, and skip the thread
   running this retro.
2. Read each thread in full from the start, including tool calls, not just messages.
3. Read the threads of any delegates it started, and of their delegates. Their work is part of the
   session.
4. If T3 cuts off a tool output you need, find the raw Pi session log in
   `~/.config/pi/agent/sessions/`. `$PI_SESSION_FILE` is the current one.

For a batch, split the threads across delegates so the raw threads stay out of your context. Give
each delegate its threads and the path to this skill, `~/.dotfiles/pi/skills/retro/SKILL.md`. Ask
it to follow "Read the threads" and "What to look for" without changing anything, and to return
candidates with citations. Then merge them.

## Where the environment lives

- Global instructions: `~/.dotfiles/pi/APPEND_SYSTEM.md`. Loaded into every thread, so it's the
  most expensive place to add text.
- Repo `AGENTS.md` or `CLAUDE.md`: loaded into every thread in that repo. Best kept to pointers
  that tell the agent where to look.
- Skills in `~/.dotfiles/pi/skills/`: the description is always loaded, the body only when used.
  Good for procedures and reference material.
- Repo docs: reference material that `AGENTS.md` or a skill points to. Check for an existing doc
  before proposing a new one.
- Pi config in `~/.dotfiles/pi/`: extensions, `mcp.json`, `settings.json`, `models.json`.
- Repo checks: lint, typecheck, tests, pre-commit hooks and CI.

## What to look for

- **Corrections.** Where did I correct the agent, repeat myself or undo its work? Each one points
  at something the environment could have told it.
- **Navigation.** Did the agent take a long time to find a file or fact? Would a pointer in
  `AGENTS.md`, a doc or a skill have got it there faster?
- **Automated checks.** Did the agent make a mistake a lint rule, type check, test or hook could
  have caught? Look at the repo's existing check commands and CI first. A check that exists but
  isn't wired up is the finding, not a new one.
- **Rules.** For a mistake that breaks a convention, prefer a deterministic check when the rule is
  mechanical (a banned API, an import shape, a file location). Write it down only when it needs
  judgement, and put it in the doc or skill that's read when it matters, not in global
  instructions.
- **Instruction weight.** Are there instructions in `APPEND_SYSTEM.md` or `AGENTS.md` that the
  agent ignored, didn't need, or that belong in a skill or doc instead? Instructions that don't
  change behaviour should go.
- **Tool economy.** Which tool calls were slow, repeated or flooded the context? Could a batched
  call, a narrower command or better tool output avoid them?
- **Information access.** Was a crucial piece of information out of the agent's reach? Would an
  MCP server, a log, read-only access to a service or a skill have given it?
- **Delegation.** Did delegates get a clear task with enough context? Were they the right model,
  were any wasted, and did review rounds stay in scope?

## Report

Number the candidates, biggest impact first. When two are close, the one that shows up in more
threads goes first. For each one, give:

- what happened, citing the thread and the tool call or message, and for a batch, how many threads
  it showed up in
- the change, naming the file and roughly what it would say or do
- how it would have changed the thread

Skip categories with nothing to report.
