# roblox-factory

A [Demiurge](https://github.com/Petri-Hub/demiurge) factory for Roblox work, run by Claude Code and picked from T3 Code as its own provider. Its agents don't see your personal Claude Code setup.

The orchestrator and modeller here are placeholders that test the wiring.

## Layout

| Path | Holds |
|---|---|
| `agents/`, `skills/`, `settings.json` | The factory itself, linked into its Claude home |
| `bin/claude-factory` | Lists agents in T3 as models, and runs the one you pick |
| `~/.factories/.homes/roblox-factory/` | Login and transcripts. Never in git |

## Differences from Demiurge

This factory has no workspace concept: no `.workspace/` folder and no evolution loop. Handoff payloads travel in the `Agent` call and its reply. Demiurge writes into this folder (see its Factory section) and uses web search instead of Context7. Changes taken from the Demiurge repository need the same treatment.

## Install

```sh
git clone https://github.com/Petri-Hub/roblox-factory ~/.factories/roblox-factory
~/.factories/roblox-factory/install.sh
```

The script prints the sign-in command and the T3 provider settings. Claude Code writes through the `settings.json` link, so check `git diff` before committing.

## Agents in T3

An agent file is the only source of its model, effort, tools, prompt, skills, context limit (`autoCompactWindow`) and `omitClaudeMd`, whether T3 picks it or another agent spawns it. Two lines are for T3:

```yaml
title: "🧊 3D Modeller"   # label in the model picker
mode: all                  # primary or all: listed. subagent: not listed
```

The wrapper keeps the T3 provider's custom models in step with these files, so don't edit that list by hand. To change the picker's order, use T3's settings.

## Limits

- A project with its own `.claude/agents/<name>.md` overrides the factory agent of that name.
- Factory agents list their tools, so they get no T3 tools, such as question cards or rendered pages.
- Switching agent in a running session changes the agent, model, effort and tools. Skills, the context limit and `omitClaudeMd` stay as the starting agent set them until the session restarts, so start a new thread when they matter.
- `bin/claude-factory` relies on how T3 Code talks to Claude Code, which neither documents. After updating either one, pick each listed agent once and switch between two.
