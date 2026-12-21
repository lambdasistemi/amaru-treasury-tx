# Data model — 528

| id | abstraction | fields | invariants |
|---|---|---|---|
| dat-bundle | bundle | version (1 or 2), command, networkMagic, signers, transactions, producers (v2 only) | version 2 iff producers present and every reference served; signers non-empty; JSON keys exactly as docs/bundle.md 608e0f6 |
| dat-bundle-tx | bundle transaction | identity, envelope{type,description,cborHex}, deadline, effects | identity = blake2b-256 of body bytes = report txId; cborHex = `--out` bytes; deadline = body validity upper bound or null; each effect one line |
| dat-signer | signer address | enterprise address of a payment key hash on the intent's network | set = required signers ∪ key-hash payment credentials of spent and collateral inputs; no duplicates |
| dat-producer | producer | identity, envelope | identity = hash of body bytes as carried; one per producing transaction; every carried producer is the source of some reference |
| dat-source | producer source | one lookup from transaction id to served bytes or not-served | the live source serves nothing (node + indexer); a test source serves fixture transactions |
