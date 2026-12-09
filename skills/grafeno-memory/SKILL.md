---
name: grafeno-memory
description: Use Grafeno as long-term memory whenever its MCP tools (recall, context, remember, checkpoint...) are connected. Use at the start of every session, before decisions that may depend on earlier work, after making a decision, and before stopping. Covers what to recall, what to store, and how to verify it.
---

# Grafeno memory

Grafeno is a graph of memories (nodes) and facts (labeled edges with the
dates they hold). Having the tools connected is not enough: use them at
these moments, even when the user does not mention memory.

## At the start of a session

1. `resume {task}`: the last checkpoint of the work you are continuing
   (what was done, what is next, blockers).
2. `context {query: "<the user's request>", budget: 1500}`: what is known
   about it, packed to a budget. Use `recall` instead when you need ids to
   act on.
3. If the project has a palace, `palace_enter {room}` (see the
   `grafeno-palace` skill).

Do this before planning. If nothing comes back, say so and go on.

## Before deciding

Before choosing a design, a library, a format or a convention, call
`context` or `recall` with the topic. Follow decisions already recorded
unless the user says otherwise; if you change one, record the new one
(below) and say which it replaces.

## What to store

Store what would cost time to find again:

| Store | Example |
| --- | --- |
| Decisions and why | "Tags are lowercase, joined by dashes: the CLI parses them that way" |
| Conventions | "CLI commands return strings and raise ValueError(USAGE)" |
| Problems and their fix | "Tests fail on Windows temp paths: use tmp_path" |
| Where things are | "Export lives in lumen/io.py" |
| User preferences | "The user wants answers in Spanish" |

`remember {name, text, importance}`:

- `name`: a short stable key (`lumen-tag-format`). Reusing a name adds to
  that memory; `on_existing: "replace"` replaces its text.
- `importance` 0..1: 0.8+ for decisions others must follow.
- One fact per memory; check with `recall` first to avoid duplicates.

Connect memories: `relate {from, to, label}` with labels such as
`depends_on`, `decided_in`, `fixes`, `supersedes`, `evidence_for`.

Never store passwords, tokens, keys or personal data.

## When something changes

- No longer true: `forget {id, mode: "invalidate"}` (keeps its history).
- A mistake: `forget {id, mode: "retract"}`.
- A memory helped or misled you: `feedback {id, verdict}` with
  `useful`, `verified` (you checked it against the code), `wrong` or
  `obsolete`.

## Verify, do not trust

A memory says what was true when it was written. Before relying on one
for code, check the repository: the file still exists, the function still
behaves that way. Tell the user which parts you verified and which come
from memory.

## Before stopping

`checkpoint {task, summary, done, next, decisions, files, tests}`, and
`validated: true` only when the work was checked (tests passed). The next
session, yours or another agent's, starts from it.

## Spending fewer tokens

- `context` with a `budget` rather than several `recall` calls.
- Pass `known_cursor` from the last `context` to get only what changed.
- `recall {limit: 5}` when you only need the best matches.
