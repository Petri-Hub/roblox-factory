# roblox-factory

A [Demiurge](https://github.com/Petri-Hub/demiurge) factory for Roblox work, run by Claude Code and picked from T3 Code as its own provider. Its agents don't see your personal Claude Code setup.

The orchestrator and modeller here are placeholders that test the wiring.

## Layout

| Path | Holds |
|---|---|
| `agents/`, `skills/`, `settings.json` | The factory itself, linked into its Claude home |
| `presets.json` | Which agents T3 lists as models |
| `bin/claude-factory` | Turns a picked preset into its agent |
| `~/.factories/.homes/roblox-factory/` | Login and transcripts. Never in git |

## Install

```sh
git clone https://github.com/Petri-Hub/roblox-factory ~/.factories/roblox-factory
~/.factories/roblox-factory/install.sh
```

The script prints the sign-in command and the T3 provider settings. Claude Code writes through the `settings.json` link, so check `git diff` before committing.

## Presets

An agent file is the only source of its model, effort, tools, prompt and skills, whether T3 picks it or another agent spawns it. To add one, create `agents/<name>.md`, add a line to `presets.json` and add the same slug to the T3 provider's custom models.

## Limits

- A project with its own `.claude/agents/<name>.md` overrides the factory agent of that name.
- Preset agents list their tools, so they get no T3 tools, such as question cards or rendered pages.
- Switching preset in a running session changes the agent, but its `skills:` arrive only when the session restarts. Until then the agent has to read them.
- `bin/claude-factory` relies on how T3 Code talks to Claude Code, which neither documents. After updating either one, pick each preset once and switch between two.
