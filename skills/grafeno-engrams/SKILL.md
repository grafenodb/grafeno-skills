---
name: grafeno-engrams
description: Teach Grafeno which memories belong together (used_together, engrams, validated checkpoints) and record facts that join several things (relate_group hyperedges). Use after finishing a task that used several memories, when recalling something whose related memories share no words, and when a fact involves three or more things.
---

# Engrams and hyperedges

## Engrams: memories used together

An engram groups memories that are used together but share no words or
facts: an incident, the runbook that fixed it, the person who knew the
flag. Once it exists, recalling one member brings the others back.

**Say what you used.** After a task, report the memories that actually
helped, two to eight, naming the task:

```text
used_together {ids: ["<id>", "<id>", "<id>"], task: "fix-cache-outage"}
```

Report only memories you used, not everything recall returned: results
that merely matched would form wrong groups.

**Close the task as checked.** When the task is done and verified:

```text
checkpoint {task: "fix-cache-outage", summary, validated: true}
```

The memories used in it become an engram of origin `experience`. Use the
same `task` name in `used_together` and in the checkpoint.

**State one directly** when you know memories belong together:

```text
engram_create {members: ["<id>", "<id>"], reason: "orion incident"}
```

**Recall with them.** `recall {query, engrams: true}` (or `context`)
brings each match's engram members right after it, marked
`used together with …`. If such a member was not relevant, say so with
`feedback {id, verdict: "wrong"}`; if it helped, `verdict: "useful"`.

`engrams {id}` shows the engrams of a memory; strength grows with use and
halves every 90 days unused.

## Hyperedges: one fact about several things

A fact between two nodes is `relate`. A fact that joins three or more,
each in a role, is a hyperedge:

```text
relate_group {label: "Meeting", participants: [
  {node: "<ana>", role: "host"},
  {node: "<luis>", role: "guest"},
  {node: "<roadmap>", role: "topic"}
], valid_from: "2026-12-09"}
```

Use it instead of several pairwise facts when the parts only make sense
together (a meeting, a deployment of a version to an environment, a
decision taken by several people). Find them with
`find_group {node}` or `find_group {label}`; end one with
`forget_group {id, mode: "invalidate"}`.
