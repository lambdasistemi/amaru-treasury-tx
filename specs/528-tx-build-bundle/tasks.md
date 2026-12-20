# Tasks — 528

## Slice writer-and-flag
- [x] T-bundle-writer: library writer, signers, producer seam, JSON encoding.
- [x] T-bundle-flag: `tx-build --bundle FILE`; no-flag output unchanged.
- [x] T-bundle-golden-cwt: golden bundle from a fixture intent passes `cwt bundle check` in a hosted job.
- [x] T-bundle-v2-fixture: epic fixture a9b36924 + 15 producers → v2 passes `cwt bundle check` (`signers=3`).
- [x] T-bundle-v1-fallback: unserved reference → v1 + one stderr line naming it.

## Slice devnet-round-trip
- [x] T-devnet-bundle-phase: devnet smoke phase tx-build --bundle → cwt sign → attach-witness → submit lands.
- [x] T-devnet-fee-wallet-control: same build without the fee wallet witness fails submit.
- [x] T-devnet-ci-job: hosted CI job runs the phase; cwt flake input pinned at 608e0f6.
- [x] T-docs: tx-build docs page mentions `--bundle` and the v1 limit.
