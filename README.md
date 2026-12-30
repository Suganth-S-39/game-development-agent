# Game Development Agent

A portable Agent Skill for coding agents working on games and interactive 3D applications. All 33 technical domains are embedded in `SKILL.md` — no external keyword library required.

## Installation

Copy this repository folder as `game-development` into your agent's skills directory. For Codex use `~/.agents/skills/`; for Claude Code use `~/.claude/skills/`. Project-local equivalents are `.agents/skills/` and `.claude/skills/`. Check your installed agent version for supported discovery paths.

On Windows, from the repository root, run `powershell -File install.ps1` if permitted by your local policy.

## Usage

Codex: `$game-development` followed by your task. Claude Code: `/game-development` followed by your task. Other Agent Skills-compatible clients: follow their installation and invocation documentation.

Example: Improve terrain realism in this existing project. Preserve its engine and layout, inspect the renderer, implement compatible terrain and material improvements, and verify performance.

## Scope

This is an instruction-based agent skill, not a standalone autonomous runtime, engine plugin, or asset pack. It relies on the host agent's tools and permissions. No engine integration or benchmark has yet been verified. See EVALS.md for proposed smoke tests.

## Contributing

Submit changes with a reproducible task, engine/version, expected behavior, and verification evidence. Avoid unsupported feature claims and proprietary assets.

## License

A license has not yet been selected. Obtain the author's approval before distributing under an open-source license.
