---
name: grafeno-palace
description: Organize and find Grafeno memories with the memory palace (palace_map, palace_enter, palace_anchor, palace_walk...). Use when a project has more than a handful of memories, at the start of a session on a project, and when storing a memory that belongs to a topic of the project.
---

# The memory palace

A palace gives a project's memories a place: rooms by topic (a module, a
feature, the deployment), each holding the memories about it. Entering a
room brings its context back in one call; walking goes from a topic to
what is around it.

## Find your way in

```text
palace_map {}                         → palaces and their rooms
palace_enter {room: "<name or id>"}   → the room's memories, decisions, experiences
```

Start a session on a project with `palace_map`, then `palace_enter` the
room of the task. `palace_enter` packs, within its budget, the decisions
around the room and the memories used with it elsewhere.

## Build it (only with a reason)

One palace per project, one room per lasting topic. Do not create rooms
for a single memory or reshape the palace on your own: propose it.

```text
palace_create {name: "lumen"}
palace_create_room {palace, name: "cli", topic: "command line commands"}
```

## Put memories in place

After `remember`, anchor the memory in its room:

```text
palace_anchor {memory: "<id>", room: "<room id>"}
```

A memory may be anchored in several rooms. `checkpoint {room}` and
`task_create {room}` tie a checkpoint or task to its room.

## Move around

| Need | Tool |
| --- | --- |
| What is near a topic | `palace_walk {topic, hops: 2}` (`engrams: true` also follows memories used together) |
| How two rooms connect | `palace_route {from, to}` |
| Rooms used together with this one | `palace_associate {room}` |
| Crowded rooms, missing doors | `palace_review {palace}` (it proposes, it does not apply) |
| Is what I believe still true? | `palace_reflect {room, expected}` |

Use `palace_reflect` when you doubt something remembered: it compares
what you expect with what the room holds and points at contradictions.
