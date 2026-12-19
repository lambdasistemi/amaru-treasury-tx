# Plan — 528

## Strategy

A pure bundle writer in the library, fed by the BuildResult tx-build already
has, plus a producer-source seam. tx-build gains `--bundle FILE`; the CLI
composes the live source from node + indexer (serving nothing today) and
writes v1 + one stderr line. Tests drive the same writer with a fixture source.

## Constraints

- Consume the bundle format at cardano-wallet-tools 608e0f6; change nothing in
  that repository.
- `cwt` enters this repository only as a flake input pinned at 608e0f6
  (recorded for a bump after cardano-wallet-tools#43), used by checks and the
  devnet smoke, never by the shipped binary.
- No new network read on the build path.
- Every acceptance obligation runs in a hosted CI job (existing command, or a
  CI change in this ticket: new check in the Build Gate list, new devnet job).

## Live boundaries

- cwt's bundle reader (format seam): crossed by running the real `cwt bundle
  check` on bundles this code writes.
- node submit (signer completeness): crossed only on devnet.

## Slices (one OWNER slice; bisect-safe commits inside it)

1. writer-and-flag: library writer + producer seam + `--bundle` flag + goldens
   checked by `cwt bundle check`, v2 golden from the epic fixture.
2. devnet-round-trip (same slice, after 1): a `bundle` phase in the devnet CLI
   smoke and its hosted CI job, with the fee-wallet negative control.
