# AGENTS.md — Agent Rig — Multi-Provider AI Software Engineering Harness

Read this file first before modifying `agent-rig-public`.

## Purpose

A portable, provider-neutral AI engineering harness unifying `AGENTS.md`, the Rigor Algorithm, 9 Golden Rules doctrines (`doctrine-check.sh`), a fail-closed git remote account firewall (`wrong-hub-preventer`), a `flock`-serialized multi-agent coordination board, and a V14 mechanism-loop auditor.

## Commands

```bash
python3 bin/mechanism-audit.py --manifest mechanisms.example.json
bash wrong-hub-preventer/test/run.sh
pytest -q tests/
```

## Module Map

  - `core/AGENTS.template.md`: Canonical <150-line cross-provider operating instructions
  - `core/RIGOR-ALGORITHM.md`: Question 0 + Six pre-work questions and completion gate specification
  - `golden-rules/doctrine-check.sh`: POSIX pre-commit & repo scanner for Golden Rules compliance
  - `wrong-hub-preventer/`: Git `pre-push` remote-owner firewall, installer (`bin/install`), and test suite
  - `board/board-post.sh`: `flock`-serialized append-only multi-agent status writer
  - `bin/mechanism-audit.py`: V14 closed-loop mechanism verifier over `mechanisms.example.json`
  - `tests/test_rig.py`: End-to-end test suite exercising V14 audit, flock board, and wrong-hub-preventer

## Invariants

1. Keep all organization names, credentials, domains, and thresholds in `.env` or external config files. Never hardcode company names, host IPs, or secrets in source files.
2. Deterministic business logic belongs in code and lookup tables, not inside LLM prompts.
3. Update `docs/HLD.md`, `docs/LLD.md`, and `.env.example` in the same commit whenever an interface or environment variable changes.
4. Run the repository smoke check and secret scan before opening a pull request.
