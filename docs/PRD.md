# Product Requirements Document — Agent Rig — Multi-Provider AI Software Engineering Harness

A portable, provider-neutral AI engineering harness unifying `AGENTS.md`, the Rigor Algorithm, 9 Golden Rules doctrines (`doctrine-check.sh`), a fail-closed git remote account firewall (`wrong-hub-preventer`), a `flock`-serialized multi-agent coordination board, and a V14 mechanism-loop auditor.

## 1. Problem

Running multiple AI coding agents across a laptop and a Linux server breaks down in predictable ways: `CLAUDE.md` balloons past 30 KB until models ignore half of it, prose rules without hooks silently rot, an agent pushes private work commits to a public GitHub remote, and parallel sessions step on the same branch. `agent-rig-public` replaces hope-based prompt rules with compact cross-provider instructions and small POSIX shell/Python gates.

## 2. Users and Jobs-to-be-Done

| Persona | Job-to-be-Done |
|---|---|
| Multi-Provider AI Engineer | Share one canonical `AGENTS.md` and pre-commit gate across Claude Code, Codex, Grok, Cursor, and Antigravity. |
| Consultant / Dual-Account Developer | Physically block pushing work-account commits to a personal GitHub remote (`wrong-hub-preventer`). |
| Multi-Agent / Multi-Host Operator | Coordinate laptop and Linux worker agents through an append-only, `flock`-safe `BOARD.md` status log. |

## 3. Core Capabilities

- Canonical `core/AGENTS.template.md` (<150 lines) encoding Two-Way Doors, Reliability Rules 1-7, Delegate-First routing, and Ponytail/Karpathy surgical-diff discipline.
- Complete 9 Golden Rules set (`golden-rules/`) plus `doctrine-check.sh --staged` pre-commit checker.
- Bundled `wrong-hub-preventer` git `pre-push` firewall with `.allowed-remotes` per-repo allowlisting and automated test suite (`wrong-hub-preventer/test/run.sh`).
- Atomic `board/board-post.sh` multi-agent coordination log (`start`, `working`, `handoff`, `done`, `blocked`).
- `bin/mechanism-audit.py` enforcing Evidence Doctrine V14 (`tool` + `adoption` + `inspection` + `iteration_cadence`).

## 4. Configurable Inputs

Adopters configure the system for their own organization without editing core application logic:

| Variable | Default / Example | Purpose |
|---|---|---|
| `AGENT_BOARD_DIR` | `~/.local/share/agent-board` | Directory storing BOARD.md and its flock lockfile |
| `AGENT_HOST_LABEL` | `workstation` | Machine identifier stamped on board lines |
| `AGENT_HARNESS_LABEL` | `claude-code` | Agent harness label stamped on board lines |
| `ALLOWED_GITHUB_OWNER` | `your-github-username` | Default GitHub user/org written into .allowed-remotes |

## 5. Phasing and Stability Exit Criteria

1. **Phase 1 (Local Synthetic Run):** Clone the repository, copy `.env.example` to `.env`, and run the quickstart commands against synthetic seed data. Exit criterion: smoke checks pass with zero external credentials.
2. **Phase 2 (Read-Only Shadow Wiring):** Connect read-only credentials or webhook listeners in shadow/dry-run mode. Exit criterion: 100 consecutive events or queries reconcile cleanly against source records.
3. **Phase 3 (Production Cutover):** Enable live writes, alerts, or routing behind bounded retry and idempotency guards.

## 6. Non-Goals

- Shipping organization-specific business rules hardcoded in application source.
- Storing credentials, personal customer records, or tenant URLs inside version control.
- Replacing deterministic validation or arithmetic with unconstrained model prompts.
