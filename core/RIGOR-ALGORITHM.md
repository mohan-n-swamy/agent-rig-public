# The Rigor Algorithm

**Canonical. Single source.** Every other file — AGENTS.md, CLAUDE.md, the doctrines,
the skill, the hooks — points here and does not restate it. Source: the owner,
"Rigor as an Algorithm", Discovering Turiya, 2026-08-31.
https://turiya.beehiiv.com/p/rigor-as-an-algorithm

## The definition

> Rigor is looking objectively at what the task is for, what the output should look
> like, what it must deliver and what it must not, then checking you are compliant at
> 100%, and ensuring at each micro step that you are still there.

Rigor is not a trait. It is not care, or thoroughness, or attention. Those cannot be
passed and cannot be failed. It is a written method, run during the work, checkable by
anyone.

## Why it is always the thing that gets dropped

Every job carries two objectives. The explicit one — get it done — announces itself and
pulls the whole time. The implicit one — get it right in one pass — announces nothing,
and is dropped first. Rigor lives entirely in the second.

## THE SIX QUESTIONS — preceded by question zero

Answer in writing, before any work begins. The rules start at the finish and walk
backward.

0. **What existing source already gives this, and what does our work add that we will act on?**
   Name the existing source by path or URL and say what it already provides. State the
   addition, who will use it, and which decision or action changes because of it. If
   there is no useful addition, use the existing source and stop. Write these as
   `EXISTING SOURCE:` and `ACTIONABLE ADDITION:` in section zero of the plan. The
   validator requires a named source and populated addition; it does not prove the
   source exists or that the addition is useful.

1. **What is this FOR — and therefore what does flawless look like?**
   Two parts, strictly in this order, because the second is meaningless without the
   first.
   - **Objective.** What is the task for? Whose problem does the output solve, and what
     do they do differently once they have it? One or two sentences.
   - **Flawless, with respect to fulfilling that objective.** As clear and detailed a
     picture of the end product as you can get, stated as facts a stranger could check,
     each one traceable to the objective. Not "a good report" — every number traces to
     a source, and a reader can act on it without calling you.

   Skip the objective and "finished" quietly becomes a description of whatever you were
   going to build anyway; the target moves to where the arrow landed and nothing can
   ever fail. A December analysis of diagnostics trends failed on exactly this: it
   explained what we did, and its purpose was never to explain what we did. Every fact
   under "flawless" must answer *how does this serve the objective* — a fact that
   cannot is not part of finished, however impressive.

2. **What must it do, and what must it NOT do, when delivered?**
   Everyone writes the first list. Almost nobody writes the second, yet nearly every
   review is about something the person should not have done. The rule was real, it was
   enforced, and it was never in the brief. **The must-not list is the whole trick.**

3. **What failure modes do I already know, and how do I prevent them?**
   A known failure is the cheapest thing to prevent and the most expensive
   to rediscover.

4. **What is the micro checklist?**
   The list you call at each step, so each of those errors is caught while the step is
   still being made — not after the whole thing is built.

5. **How do I make a failed check impossible to miss, rather than only detectable?**
   A template with the required sections already in it. One source for the number that
   appears on ten slides. **"I will be careful" is not an answer; it is the absence of
   one.** Strongest first: template · single source · derived-not-hand-kept · generator ·
   gate · broken fixture · ban the shape.

6. **How do I sequence the checks?**
   Some run micro, on each piece as it is made. Some only mean anything at the higher
   level, on the assembly of those pieces. Decide which is which before you start, or
   the assembly-level faults hide until the end.

**Then run it. Not file it.** Run it, step by step, while the work is being made.

## Before the word "done", one question

**What did I run?** Not what did I read. Not what do I believe. What check actually ran,
and could it have failed?

If a check ran, say done. If none did, exactly two honest moves remain: run the check
now, or withdraw the word. *"Written but not yet verified"* is a legitimate, useful
state, and saying it costs far less than a review discovering it. Done on the strength
of a feeling is not available.

## When this is mandatory — "big enough"

Write the rigor file, every time, when ANY of these is true. Whether to stop and ask the owner is the Two-way doors edict in `~/.agents/AGENTS.md`, not this list:

- it will touch three or more files
- it creates a new user-facing surface or document
- it changes behaviour someone else depends on — API, schema, deploy, prod data
- it cannot be undone with `git checkout` alone — migration, deploy, external write,
  published artifact, sent message
- redoing it from scratch would cost more than about thirty minutes

The mechanical proxy the gate enforces: **the third distinct non-scratch file edited in
a session.** By then the change is big by the first test above, so a `.rigor.md` must
exist.

## The default behaviour

When a request meets "big enough", write question zero and the six answers before the
third file. On a two-way door, proceed and show him after. On a one-way door, stop
until he opens it. Do not ask whether to run the rigor protocol when the answer would
be a rubber stamp.

## The artifact

Answers live in a `.rigor.md` beside the work (repo root, or the spec/feature
directory). Template: `~/.claude/templates/rigor.md`. Produced and validated by the
`/rigor` skill. Three mechanisms; the Stop module also carries V13's skill-checklist half
(`EVIDENCE-DOCTRINE.md` V13):

- **Before the work:** `~/.claude/hooks/rigor-gate.sh` (PreToolUse). It counts the distinct
  files a session edits through Write, Edit, MultiEdit and NotebookEdit; scratch and
  bookkeeping paths are excluded, and a `rigor: small` Write or Edit is not counted unless the
  session is already bound. From the third file on (`RIGOR_FILE_THRESHOLD`), each edit needs a
  `.rigor.md` that passes `--validate` and is bound to this session: the one this session last
  wrote or edited, else the nearest one above the edited file if it was modified after the
  session began. An older plan up the tree does not count (since 2026-09-29). It checks the
  shape of the answers, not whether they run.
- **Running the answers:** `~/.claude/scripts/rigor-run.py <.rigor.md>` runs the last
  backtick span of each FLAWLESS bullet in §1 (checkbox or not) and of each MUST NOT row or
  bullet in §2. A row whose first cell is a short ID keeps it; any other row or bullet gets
  `NR`/`NB` numbers, and none is dropped. Only commands run. A check that starts `HUMAN:` or
  `REVIEW:` needs `python3 ~/.claude/scripts/rigor-run.py <file> --sign ID FILE`, then a re-run.
  `UNRUN`, and a requirement with no check at all, stay open. §4 and the MUST list are not run.
  Only IDs on the single `Rules cited: T6, A28` line (or `Rules cited: none`) add `DR:<ID>` REVIEW items from `~/.agents/golden-rules/review-questions.tsv`, signed through `--sign ID FILE`; unknown IDs fail, non-REVIEW IDs report their enforcement homes, and a missing line only hints at known IDs mentioned in the answers.
  It writes `.rigor.receipt.tsv` beside the file.
- **Before "done" (the Stop module's rigor half):** `~/.claude/hooks/modules/rigor-receipt.sh`,
  for a session bound to one or more `.rigor.md`; each needs its own green receipt. A sentence
  matching `CLAIMS_DONE_RE` gets a one-line warning, never a block (lean-rig, 2026-11-06), unless
  the receipt lists every current requirement with
  its current check, matches the current answers, and is newer, by mtime against the run's
  start, than every file still in the session's edit ledger. Every row must be PASS or SIGNED,
  and each sign-off's evidence file must be newer than the latest ledger edit. The same sentence
  passes if it also matches `CLAIMS_HEDGE_RE`. Both patterns are defined only in
  `~/.claude/hooks/modules/claims-regex.sh`, the single source of the claim patterns.
  A bound session is also held to the `rigor-standing` checklist
  (`~/.claude/skill-checklists/rigor-standing/CHECKLIST.md`): the doctrines' done-time rules as
  REVIEW items, asked by the skill half at a completion claim and signed with
  `skill-check.py rigor-standing --sign-review FILE`. When the work is inside a git repository,
  `~/engineering hub` (Linux: `~/work/engineering-hub`) or `~/.claude/hooks`, the session is also held to `work-review`
  (`~/.claude/skill-checklists/work-review/CHECKLIST.md`), the project context rules (since
  2026-09-28, wave 8).
  Limits: files touched only through the shell are not seen; completion said in words outside
  the vocabulary is not detected; a hedge anywhere in the sentence exempts it; a receipt forged
  on purpose cannot be told from a real one. The warning flags the shortcut, not deliberate fraud.

Gate overrides: `rigor: small` declares a small edit. `RIGOR_GATE_OFF`, while set in the
hook's environment, disables the pre-work gate with its binding and ledger, but not the Stop
check. A human prompt with the standalone line `rigor: mute session` mutes the pre-work gate
and both halves of the Stop check for that session; agent hand-backs, task notifications,
tool results and compaction summaries cannot. Kill files (the agent cannot create one: the
killswitch guard needs Operator's typed `allow-disable <gate>`): `~/.claude/state/rigor-gate.disabled` switches off the pre-work
gate and the Stop check's rigor half; `rigor-receipt.disabled` both Stop halves;
`skill-receipt.disabled` the skill half only. Every override must be removed to restore the
gates.

## Related

- `~/.claude/hooks/evidence-gate.sh` — the provenance gate and the only blocking Stop check, at
  most once a turn: a done, deployed or verified claim (patterns in
  `~/.claude/hooks/modules/claims-regex.sh`) needs `[ran:… exit N]` or `[opened:…]` evidence from
  the session, or must name what a completed call touched; `[inferred]` backs other claims
  only. It runs no checks. A subagent's unproven claim is a finding for the parent, never a block.
- `~/.agents/golden-rules/EVIDENCE-DOCTRINE.md` — the long-form treatment. This file is
  the authority on the questions themselves.
