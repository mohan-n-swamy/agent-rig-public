# Agent Rig — Multi-Provider AI Software Engineering Harness

A portable, provider-neutral AI engineering harness unifying `AGENTS.md`, the Rigor Algorithm, 9 Golden Rules doctrines (`doctrine-check.sh`), a fail-closed git remote account firewall (`wrong-hub-preventer`), a `flock`-serialized multi-agent coordination board, and a V14 mechanism-loop auditor.

![Agent Rig — Multi-Provider AI Software Engineering Harness Overview](docs/screens/overview.png)

![Workflow & Execution Surface](docs/screens/workflow.png)

## Why This Exists

Running multiple AI coding agents across a laptop and a Linux server breaks down in predictable ways: `CLAUDE.md` balloons past 30 KB until models ignore half of it, prose rules without hooks silently rot, an agent pushes private work commits to a public GitHub remote, and parallel sessions step on the same branch. `agent-rig-public` replaces hope-based prompt rules with compact cross-provider instructions and small POSIX shell/Python gates.

## Key Capabilities

- Canonical `core/AGENTS.template.md` (<150 lines) encoding Two-Way Doors, Reliability Rules 1-7, Delegate-First routing, and Ponytail/Karpathy surgical-diff discipline.
- Complete 9 Golden Rules set (`golden-rules/`) plus `doctrine-check.sh --staged` pre-commit checker.
- Bundled `wrong-hub-preventer` git `pre-push` firewall with `.allowed-remotes` per-repo allowlisting and automated test suite (`wrong-hub-preventer/test/run.sh`).
- Atomic `board/board-post.sh` multi-agent coordination log (`start`, `working`, `handoff`, `done`, `blocked`).
- `bin/mechanism-audit.py` enforcing Evidence Doctrine V14 (`tool` + `adoption` + `inspection` + `iteration_cadence`).

## Quickstart (Under 5 Minutes)

```bash
git clone https://github.com/mohan-n-swamy/agent-rig-public.git
cd agent-rig-public
cp .env.example .env
python3 bin/mechanism-audit.py --manifest mechanisms.example.json
bash wrong-hub-preventer/test/run.sh
pytest -q tests/
```

## Configure for Your Organization

Set your inputs in `.env` (see `.env.example` for every option):

| Variable | Example | Purpose |
|---|---|---|
| `AGENT_BOARD_DIR` | `~/.local/share/agent-board` | Directory storing BOARD.md and its flock lockfile |
| `AGENT_HOST_LABEL` | `workstation` | Machine identifier stamped on board lines |
| `AGENT_HARNESS_LABEL` | `claude-code` | Agent harness label stamped on board lines |
| `ALLOWED_GITHUB_OWNER` | `your-github-username` | Default GitHub user/org written into .allowed-remotes |

## Adaptation Steps

1. Copy `core/AGENTS.template.md` to `~/.agents/AGENTS.md` and symlink `~/.claude/CLAUDE.md` to it.
2. Create `.allowed-remotes` in each repo with your permitted GitHub org or username and run `wrong-hub-preventer/bin/install <repo>`.
3. Add your own project hooks and scheduled checks to `mechanisms.json` and validate with `python3 bin/mechanism-audit.py`.

## Documentation & AI Agent Discovery

- **[AI-README.md](AI-README.md)** — Machine-readable capabilities, required inputs, and adaptation playbook for Claude Code, Codex, Cursor, and AI agents.
- **Live Web & AI Index Page:** `https://mohan-n-swamy.github.io/repos/agent-rig-public/`
- **[llms.txt](llms.txt)** & **[llms-full.txt](llms-full.txt)** — Structured `llmstxt.org` index and single-file complete specification corpus.
- **[ai-manifest.json](ai-manifest.json)** & **[.well-known/agent.json](.well-known/agent.json)** — Schema.org `SoftwareSourceCode` & Agent Card JSON metadata.
- **[AGENTS.md](AGENTS.md)** — Repository commands and invariants for coding agents.
- **[Product Requirements (PRD)](docs/PRD.md)** — Personas, jobs-to-be-done, inputs, and phasing.
- **[Working-Backwards PR-FAQ](docs/PR-FAQ.md)** — Press release, adopter FAQ, and engineering FAQ.
- **[High-Level Design (HLD)](docs/HLD.md)** — Mermaid architecture diagram, decisions, and scaling boundaries.
- **[Low-Level Design & Runbook (LLD)](docs/LLD.md)** — Module map, `.env` contract, and operational runbook.
- **[2026 Research & Landscape Notes](docs/RESEARCH-2026.md)** — Ecosystem comparison, standards alignment, and modernization decisions.

## Search Keywords

`ai-agents`, `agent-harness`, `claude-code`, `devops`, `git-hooks`, `multi-agent`, `context-engineering`, `developer-tools`, `dotfiles`, `open-source`

## License

MIT — see [LICENSE](LICENSE).
