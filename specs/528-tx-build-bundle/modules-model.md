# Modules model — 528

| id | module | responsibility | depends on |
|---|---|---|---|
| mod-bundle | `Amaru.Treasury.Bundle` (new, lib) | pure: build the bundle value (header, transaction, signers, producers/version) from a built transaction, the resolution of its inputs, the intent, the network, and served producers; encode it as JSON | ledger types, IntentJSON (rationale), Build.Result |
| mod-producer-source | `Amaru.Treasury.Bundle` (same module, or `.Producers` if it grows) | the producer-source seam: a record of one function from a transaction reference to a served producer or not-served; the live source from node + indexer | Backend (existing provider only) |
| mod-cli | `Amaru.Treasury.Cli.TxBuild` (changed) | `--bundle FILE` option; after a validated build write the bundle and the one stderr line on fallback | mod-bundle |

Dependency direction: Cli → Bundle → (ledger, IntentJSON, Build.Result). The
Bundle module never imports Cli or does IO beyond the source it is handed.
Data rows: data-model.md. Signatures: functions-model.md.
