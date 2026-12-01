# 2026 Multi-Agent Engineering Harness Research & Design Notes

In 2026, teams running Claude Code, OpenAI Codex, Cursor, Grok, and background VPS agents simultaneously face **instruction bloat**, **cross-account git push accidents**, and **unwired Markdown rules** (where an audit of 213 prose rules found only 5 actually executed at a trigger).

`agent-rig-public` packages the four structural fixes:
1. **One `<150-line` `AGENTS.md` Core + Ratchet:** Every line must trace to a real failure; lines made redundant by stronger models are stripped (`harness-stripping`).
2. **Fail-Closed Git Account Firewall (`wrong-hub-preventer`):** Symlinked `pre-push` hook requiring an explicit `.allowed-remotes` owner manifest per repository.
3. **Staged-Only Doctrine Gate (`doctrine-check.sh --staged`):** Blocks new technical debt (float currency, word-typed status columns, unescaped `innerHTML`, hardcoded keys) on staged lines without false-blocking legacy files.
4. **V14 Closed-Loop Mechanism Audit (`bin/mechanism-audit.py`):** Verifies every declared rule has a tool, live trigger adoption, failure inspection, and retirement cadence.
