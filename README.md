<h1 align="center">🏭 roblox-factory</h1>

<br>

<h3 align="center">A software factory for the full Roblox development workflow.<br>Agents for planning, modelling, texturing, and implementation — running in T3 Code</h3>

<p align="center">
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-D97757?logo=claude&logoColor=white" /> <a href="https://github.com/Petri-Hub/roblox-factory/commits/main"><img alt="Last commit" src="https://img.shields.io/github/last-commit/Petri-Hub/roblox-factory" /></a>
</p>

<br>

## About

> **TL;DR:** a software factory wired into T3 Code as its own provider. Pick an agent from the model list and it runs with its own model, tools and instructions, isolated from your personal Claude Code setup. Built for the full Roblox development workflow: planning, 3D modelling, texturing, implementation, and release.

## How it works

<p align="center">
  <img src="assets/how-it-works.svg" alt="T3 Code lists factory agents as custom models. The wrapper runs the picked agent with its own Claude home, model, tools, skills and settings. Agents call each other through the Agent tool. The factory folder holds agents, skills and settings.json, linked into the Claude home. Demiurge writes into the factory folder, which feeds back into T3." />
</p>

T3 Code lists factory agents as custom models. When you pick one, the wrapper runs it with its own Claude home, model, effort, tools, skills and settings — isolated from your personal setup. Agents call each other through the `Agent` tool. Demiurge writes new agents and skills into the factory folder, which feeds back into T3's model list.

## Agents

| Icon | Agent | Purpose | Model |
|:---:|---|---|---|
| 🏺 | [Demiurge](agents/Demiurge.md) | Creates, validates, and evolves agent files, pipeline skills, plan templates, handoff skills, and rule systems | Claude Opus 4 |
| 🧭 | [Orchestrator](agents/orchestrator.md) | Coordinates specialist agents for multi-step work, delegating modelling to the modeller | Claude Sonnet 4 |
| 🧊 | [3D Modeller](agents/modeller.md) | Writes Wavefront OBJ meshes for game assets, following the obj-modelling rules | Claude Haiku 3.5 |

## Layout

| Path | Holds |
|---|---|
| `agents/` | Agent files — identity, tools, skills, pipelines |
| `skills/` | Pipeline skills, specializations, plan templates |
| `settings.json` | Claude Code settings linked into the factory home |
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

## Related projects

| 🏺<br>[demiurge](https://github.com/Petri-Hub/demiurge) | 🧪<br>[roblox-with-swe](https://github.com/Petri-Hub/roblox-with-swe) | 🐦<br>[pepper](https://github.com/Petri-Hub/pepper) |
|---|---|---|
| The meta-harness this factory runs on. Demiurge writes agents and skills here. | The Roblox game project this factory is built for. | The Hermes agent setup that inspired this layout. |

## References

- [Demiurge](https://github.com/Petri-Hub/demiurge): the meta-harness that writes agents and pipelines
- [Claude Code docs](https://code.claude.com/docs): the runtime — subagents, settings, permissions
- [Claude Code skills](https://code.claude.com/docs/en/skills.md): the skill format pipelines are written in
- [roblox-with-swe](https://github.com/Petri-Hub/roblox-with-swe): the game project this factory supports
