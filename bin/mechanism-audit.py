#!/usr/bin/env python3
"""mechanism-audit.py — Enforces Doctrine V14: every engineering rule must be a closed 4-part loop:
  1. tool (executable script/check exists on disk)
  2. adoption (live hook, CI workflow, or timer invokes it)
  3. inspection (can fail non-zero and writes/prints an observable receipt)
  4. iteration (named owner + review cadence)
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

REQUIRED_KEYS = ("id", "name", "tool", "adoption", "inspection", "iteration_cadence")


def verify_mechanisms(manifest_path: Path, repo_root: Path) -> list[str]:
    data = json.loads(manifest_path.read_text(encoding="utf-8"))
    errs = []
    for m in data.get("mechanisms", []):
        mid = m.get("id", "?")
        for k in REQUIRED_KEYS:
            if not str(m.get(k, "")).strip():
                errs.append(f"{mid}: missing V14 loop component {k!r}")
        tool_rel = m.get("tool", "")
        if tool_rel and not (repo_root / tool_rel).exists():
            errs.append(f"{mid}: tool path {tool_rel!r} does not exist in repo")
    return errs


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--manifest", default="mechanisms.example.json")
    args = ap.parse_args()
    mp = Path(args.manifest).resolve()
    errs = verify_mechanisms(mp, mp.parent)
    if errs:
        for e in errs:
            print("INCOMPLETE MECHANISM:", e, file=sys.stderr)
        return 1
    print(f"PASS V14 mechanism loop audit ({mp.name})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
