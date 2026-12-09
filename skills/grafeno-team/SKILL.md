---
name: grafeno-team
description: Work with other agents through Grafeno's collaboration tools (goal_join, task_claim, events_sync...). Use when the collaboration tools are connected and other agents, or other people's agents, may work on the same repository or request; always use it before starting work on a request that a team could share.
---

# Working as a team through Grafeno

Several agents (of different people, providers or machines) may get the
same request and the same repository. Without coordination each does the
whole job and the fast one finishing does not stop the others. Grafeno
makes it one piece of work: a goal, split into tasks that one agent holds
at a time.

## 1. Join before working

```text
agent_start {agent_id: "<you>-<provider>"}        → session, held tasks, goals
goal_join {title: "<the user's request, word for word>"}
```

`goal_join` answers a `role`:

| role | What to do |
| --- | --- |
| `planner` | You opened the goal: plan it (step 2). |
| `member` | Someone else opened it. Do not start the work alone: claim its tasks (step 3). With no task yet, wait for the plan: `events_sync {wait_seconds: 60}`. |
| `done` | It is over. Do not work on it: report its `summary` to the user and stop. |

If `agent_start` lists tasks you hold (you restarted), go on with them.

## 2. Plan (planner only)

Split the work into tasks that touch different files, three to eight:

```text
task_create {id: "model", title: "...", description: "files, what done means", goal: "<goal id>"}
task_create {id: "storage", title: "...", description: "...", goal: "<goal id>"}
task_create {id: "release", title: "...", goal: "<goal id>", depends_on: ["model", "storage"]}
```

Plan so that teammates can start at once: a chain of `depends_on` leaves
everyone but you waiting. Before creating the tasks, `remember` the
interfaces between them (module names, function signatures, file format,
how to run the tests), so that tasks build against them instead of
against each other's code; keep `depends_on` for a task that truly cannot
start before another ends, such as the final check. Then claim one task
yourself, like the others.

## 3. Claim, work, end

```text
task_claim {session}                         → {id, lease, fence, expires_at} or why not
task_resume {id}                             → the last checkpoint (taking over? start from it)
resource_reserve {id, lease, fence, resources: ["file:src/cli.py"]}
  … work …
task_renew {id, lease, fence}                before expires_at (lease_seconds 120–300)
task_checkpoint {id, lease, fence, summary, done, next, files, commit}
task_end {id, lease, fence, how: "complete"}
```

- `task_claim` without `id` takes the best ready task. When it answers
  `none`, `waiting` says who holds what until when: wait with
  `events_sync {wait_seconds: 60}`, do not ask again in a loop, and do not
  do a task someone else holds.
- Checkpoint after each meaningful step: if you crash, whoever takes over
  starts from it.
- `agent_heartbeat {session, task}` about once a minute while you work or
  wait, or teammates see you as absent.
- Any answer `stale`, `expired` or `not_holder`: your lease is gone and
  another agent may have the task. Stop that task, do not push its code,
  and claim again.

## 4. Git with others

- `git pull --rebase` before you start a task and again before pushing.
- Push only the files of your task; if the rebase conflicts in a file
  another task owns, keep their version and adapt yours.
- Put the commit id in the checkpoint.

## 5. Finish the goal

When `goal_get {id}` shows no open task, run the full tests, then:

```text
goal_end {id, how: "complete", summary: "what was built and how to run it"}
```

Everyone sees `goal.completed`; an agent joining later is told to stop.
If you are a member and the goal completes, stop and tell the user.

## Waiting well

`events_sync {name: "<you>", wait_seconds: 60}` returns as soon as
something happens (a task freed, a lease expired, `goal.completed`, a
teammate's decision) and costs one call. Pass back the `cursor` it gave.
`agent.absent` means an agent stopped answering: its lease will expire
and its task return to the pool.
