# Low-Level Design (LLD) & Operations Runbook — Agent Rig — Multi-Provider AI Software Engineering Harness

This document defines the module responsibilities, environment contract, and operational procedures for `agent-rig-public`.

## 1. Module and File Inventory

| Path | Responsibility |
|---|---|
| `core/AGENTS.template.md` | Canonical <150-line cross-provider operating instructions |
| `core/RIGOR-ALGORITHM.md` | Question 0 + Six pre-work questions and completion gate specification |
| `golden-rules/doctrine-check.sh` | POSIX pre-commit & repo scanner for Golden Rules compliance |
| `wrong-hub-preventer/` | Git `pre-push` remote-owner firewall, installer (`bin/install`), and test suite |
| `board/board-post.sh` | `flock`-serialized append-only multi-agent status writer |
| `bin/mechanism-audit.py` | V14 closed-loop mechanism verifier over `mechanisms.example.json` |
| `tests/test_rig.py` | End-to-end test suite exercising V14 audit, flock board, and wrong-hub-preventer |

## 2. Environment Variable Contract

| Variable | Default / Example | Required | Description |
|---|---|---|---|
| `AGENT_BOARD_DIR` | `~/.local/share/agent-board` | Yes | Directory storing BOARD.md and its flock lockfile |
| `AGENT_HOST_LABEL` | `workstation` | Yes | Machine identifier stamped on board lines |
| `AGENT_HARNESS_LABEL` | `claude-code` | Yes | Agent harness label stamped on board lines |
| `ALLOWED_GITHUB_OWNER` | `your-github-username` | Yes | Default GitHub user/org written into .allowed-remotes |

## 3. Extension Recipe

1. Copy `core/AGENTS.template.md` to `~/.agents/AGENTS.md` and symlink `~/.claude/CLAUDE.md` to it.
2. Create `.allowed-remotes` in each repo with your permitted GitHub org or username and run `wrong-hub-preventer/bin/install <repo>`.
3. Add your own project hooks and scheduled checks to `mechanisms.json` and validate with `python3 bin/mechanism-audit.py`.

## 4. Operations Runbook

### 1. Install git pre-push firewall into all repos under ~/work

```bash
wrong-hub-preventer/bin/install --all ~/work
```

### 2. Wire staged doctrine check into global git pre-commit

```bash
git config --global core.hooksPath ~/.config/git/hooks  # chain golden-rules/doctrine-check.sh --staged
```

### 3. Post status to shared multi-agent board

```bash
./board/board-post.sh my-repo start "Beginning feature slice"
```
