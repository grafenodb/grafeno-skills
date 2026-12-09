# Grafeno skills

Agent skills that make coding agents actually use Grafeno: an MCP server
being connected is not enough, since agents do not reach for memory tools
on their own. Each skill is a folder with a `SKILL.md` (the open skills
format: a name, a description that says when it applies, and short
instructions), loaded only when its task comes up.

| Skill | When it applies |
| --- | --- |
| [`grafeno-memory`](skills/grafeno-memory/SKILL.md) | Every session: resume, recall before deciding, remember decisions, verify, checkpoint |
| [`grafeno-team`](skills/grafeno-team/SKILL.md) | Several agents on one request or repository: goals, tasks with leases, waiting, finishing together |
| [`grafeno-palace`](skills/grafeno-palace/SKILL.md) | Projects with many memories: rooms, entering, anchoring, walking |
| [`grafeno-engrams`](skills/grafeno-engrams/SKILL.md) | Memories used together, validated tasks, facts about several things (hyperedges) |

They need a Grafeno server (0.10.0 or later; `grafeno-team` goals need the
release after 0.10.0) connected as an MCP server, with the `memory` and
`collaboration` tool profiles for all four:

```sh
grafeno mcp --url http://127.0.0.1:7810 --token <key> --namespace <project> \
  --profile memory,collaboration --as <your-agent-name>
```

## Install

Skills are read from a `skills/` folder in the agent's configuration
folder, in your home (for every project) or in a repository (for that
project only). Most agents read the shared `.agents/skills`; some read
their own folder too, such as `.claude/skills`.

With the installer, which copies the four skills (run it again to update):

```sh
# every project, in ~/.agents/skills and ~/.claude/skills
sh install.sh
# only this repository, in ./.agents/skills and ./.claude/skills
sh install.sh --project
# another folder
sh install.sh --dir <another skills folder>
```

```powershell
.\install.ps1
.\install.ps1 -Project
.\install.ps1 -Dir "<another skills folder>"
```

Or by hand: copy each folder under `skills/` into the agent's `skills/`
folder. With a skills package manager that reads this layout:

```sh
npx skills add grafenodb/grafeno-skills
```

A plugin marketplace is described in `.claude-plugin/marketplace.json`
for agents that install plugins from a repository.

## What they ask of the agent

- At the start: resume the last checkpoint and read the context of the
  request; join the team's goal when there is one.
- Before deciding: recall what was decided.
- After deciding: remember it, once, with a stable name.
- With others: one goal per request, one holder per task, wait with
  `events_sync` instead of polling, stop when the goal is completed.
- Before stopping: a checkpoint, validated only when the work was checked.
- Never: secrets in memory, or a memory taken as proof of what the code
  does now.

## License

MIT or Apache 2.0, at your option.
