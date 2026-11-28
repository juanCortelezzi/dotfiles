---
name: council
description: Use when I say "council".
---

# Council

The council is a group of different models that all work on the same request, such as reviewing
code or evaluating a technical decision. Its value is the diversity of their opinions. Give every
member the same request and context, including the goal, scope and what to review. Never split the
work between them.

Run the members in parallel. Tell them not to change files, write to GitHub or other external
systems, or start their own sub-tasks or council.

Summarise where the members agree, where they disagree and what you recommend.

## Council members

If I name council members, use those. Otherwise use the default council. Use the latest version of
each model available through your delegation tools at high reasoning effort.

- **Default council:** Claude Opus, GPT Sol.
- **Elders:** Claude Fable, GPT Astra. Add them only when I ask for the elders.

If a member is unavailable, tell me and continue with the rest instead of substituting it.

## Reviewing changes

Ask every member to rate the changes from 1 to 10 and to list what they would change. Do not tell
them the rating I asked for.

Fix the findings you agree with and push back on scope creep and nits. Only fix your changes or
mine. For anyone else's changes, report the findings.

Stop when you fixed nothing, when every member reaches the rating I asked for, or after 3 rounds
unless I ask for more. Otherwise, run another round and tell the members what you pushed back on and
why.

When you stop, show a table with each member's rating per round. Tell me what you fixed, what you
pushed back on, what you changed after the last round and whether the changes are ready for my
review.
