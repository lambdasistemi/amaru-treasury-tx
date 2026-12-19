# Bundle fixtures (#528)

Frozen by the epic owner of lambdasistemi/cardano-wallet-tools#45; the
format they exercise is cardano-wallet-tools `docs/bundle.md` at commit
608e0f6. Copied unchanged; the expected values the specs compare with
are read from these files at run time, never retyped.

| file | what | sha256 |
|---|---|---|
| `epic-bundle.json` | version 2 bundle of the epic disburse transaction a9b36924…: one transaction, 15 producers, 3 enterprise signers | `06a511e3cc323b3ef3d89b9e518eb9d7ede88d29c83839fa58a23a19c03d4b7b` |
| `epic-tx.hex` | the transaction's CBOR hex, as `tx-build --out` writes it | `c9b6f7830449ad80a9d0817eeaae44922f0b3504104bc226c6b14708c4d1e288` |
| `epic-tx.json` | the same transaction as a text envelope | `38567e24edb20ec461ce3e3345bbc0f221f88b8431288c6263fab2891c22433a` |
| `epic-signers.txt` | the signer addresses the epic transaction needs, one per line | `7a3e5ce0e49b8d091dbf5f72e1f216d481629af9035ded9f0fd3486d2436db90` |
