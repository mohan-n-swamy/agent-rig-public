# Discovery cascade (3 layers, both vaults)

Walk in order; skip a layer only if its artifact is absent. Say what you searched. Open Brain and Atlas are Operator's recall surfaces, not agent corpora: never ingest All Files Index or Atlas MOCs as a corpus (keep Atlas generated).

1. **Registry** (`projects.yaml` workshop, `knowledge_garden.yaml` KnowledgeGarden): name -> path. Exists so you never tree-scan to find a thing.
2. **Page** (`wiki/<wiki_page>.md`, or the person / KR / topic note the yaml names): current-state truth. Exists so status and gotchas come from the answer of record, not inferred from imports.
3. **`rg` + Read** inside the one `repo_path` / yaml path only. Exists for exact text once the thing is located; never vault-wide.

Only where `<repo>/.codegraph/` exists: `codegraph_explore` (`projectPath` = repo) before step 3, for verbatim symbols, call paths and blast radius. No index, skip it; indexing is Operator's call. If the MCP is not attached, `codegraph explore "<symbols or question>"` in the shell prints the same output. Never run code-intel layers on the KnowledgeGarden vault.

Rules: a graph edge is a lead, code is proof; same-API implementations are not reuse. Never scan `claude projects/` to find a repo; use the registry. Missing page is not a missing project; a yaml id missing after `bin/generate-project-indexes.rb --check` is. Never read or edit the peer vault; locate its thing through its registry and tell the owner which vault to open. The iCloud KnowledgeGarden path is dead.
