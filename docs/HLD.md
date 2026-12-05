# High-Level Design (HLD) — Agent Rig — Multi-Provider AI Software Engineering Harness

A portable, provider-neutral AI engineering harness unifying `AGENTS.md`, the Rigor Algorithm, 9 Golden Rules doctrines (`doctrine-check.sh`), a fail-closed git remote account firewall (`wrong-hub-preventer`), a `flock`-serialized multi-agent coordination board, and a V14 mechanism-loop auditor.

## 1. System Topology

```mermaid
flowchart LR
    Core["core/AGENTS.template.md"] --> Harnesses["Claude Code · Codex · Grok · Cursor"]
    Commit["git commit"] --> PreCommit["golden-rules/doctrine-check.sh --staged"]
    Push["git push"] --> PrePush["wrong-hub-preventer/hooks/pre-push"]
    Agents["Laptop + Server Agents"] -->|"flock append"| Board["board/BOARD.md"]
    Audit["bin/mechanism-audit.py"] -->|"verifies V14 loop"| Mechanisms["mechanisms.example.json"]
```

## 2. Architectural Decisions and Rejected Alternatives

| Decision | Why It Holds | Rejected Alternative |
|---|---|---|
| Symlinked `pre-push` + `.allowed-remotes` fail-closed | Missing `.allowed-remotes` blocks the push rather than silently allowing cross-account leaks, and hook updates propagate everywhere. | Per-repo copied hook scripts that drift |
| `doctrine-check.sh --staged` scans staged diff only | Blocks new violations without firing on legacy debt in untouched files, preventing `--no-verify` bypass habits. | Whole-repo lint inside pre-commit |
| Append-only flat file + `flock` for multi-agent coordination | Zero daemon, zero database, SSH-friendly, and inspectable with `tail -n 20`. | Heavyweight Redis/Postgres coordination broker |

## 3. Data Flow and Failure Boundaries

1. **Configuration Boundary:** Startup validates `.env` variables and declarative config schemas before accepting traffic or running scheduled jobs.
2. **Adapter Boundary:** External services (databases, chat channels, HRMS, warehouses, or LLM providers) sit behind explicit adapter modules so failures stay isolated and testable with local mocks.
3. **Observability and Audit:** State transitions and job executions emit structured logs and deterministic status records rather than mutating state silently.

## 4. Scaling Notes

- **1x to 10x load:** Single-node Docker Compose or process supervisor handles standard team workloads with indexed database queries and bounded worker concurrency.
- **First bottleneck at 10x+:** High-frequency webhook or batch ingestion queues; mitigate by separating the stateless HTTP receiver from background worker processes sharing Redis or PostgreSQL locks.
