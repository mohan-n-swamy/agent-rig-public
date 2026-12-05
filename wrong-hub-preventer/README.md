# wrong-hub-preventer

**Blocks `git push` to the wrong GitHub account/remote.** A committed allowlist declares which accounts a repo may push to; a `pre-push` hook refuses any push whose target isn't on the list.

## Why

Two GitHub identities on one machine (`mohan-n-swamy` = public/OSS, `org_bot` = work) means one wrong `git remote set-url` or a copied `.git/config` can push private/work code under the public account — or leak an OSS repo into a private org. `gh auth` silently uses whichever account is active. Intention doesn't stop it; a hook does.

## How it works

1. Each repo commits a `.allowed-remotes` manifest at its root — the accounts/hosts it's allowed to push to.
2. `pre-push` hook reads the manifest, resolves the push target from the remote URL, and **exits non-zero (blocks the push)** if the target account isn't listed.
3. Optional: also warns when the commit author email doesn't match the account's expected identity.

Fail-closed: no manifest → block with an instruction to create one. A missing guard must never silently allow.

## Install

```bash
bin/install <path-to-repo>          # symlinks the pre-push hook + scaffolds .allowed-remotes
bin/install --all                   # install into every git repo under a root
```

## `.allowed-remotes` format

```
# one account (or host/account) per line; comments with #
org_bot
# github.com/org_bot        # host-qualified form also accepted
```

## Verify (V-gate)

```bash
test/run.sh    # asserts: allowed push passes, wrong-account push blocks, missing manifest blocks
```

## Guard (G-guard)

The hook itself IS the durable regression detector — it runs on every push, in every installed repo. `test/run.sh` guards the hook's own logic.
