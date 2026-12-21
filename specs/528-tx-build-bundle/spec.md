# 528 — tx-build writes a cardano-wallet-tools bundle

Issue: lambdasistemi/amaru-treasury-tx#528. Parent: lambdasistemi/cardano-wallet-tools#45.
Format consumed (not changed): cardano-wallet-tools `docs/bundle.md` at 608e0f6.
Class: changes behaviour (new CLI output).

## User story (P1)

As a treasury signer, I run
`amaru-treasury-tx tx-build --intent intent.json --out unsigned-tx.hex --bundle bundle.json`,
then `cwt sign bundle.json --signing-key-vault <vault>` once per required key,
and observe detached witnesses that `amaru-treasury-tx attach-witness` accepts
and that the node accepts on `submit`.

## Requirements

- bundle-flag: `tx-build --bundle FILE` writes one bundle JSON to FILE after a
  successful, validated build. `tx-build` without `--bundle` behaves exactly as
  before (same stdout, `--out` bytes, `--report` bytes, stderr trace, exit).
- bundle-transaction: the bundle carries exactly one transaction: `identity`
  is the transaction id of the built body, `envelope` is the text envelope
  `Unwitnessed Tx ConwayEra` / `Ledger Cddl Format` whose `cborHex` is the
  exact bytes written to `--out`, `deadline` is the body's validity upper
  bound (or null), `effects` are one-line texts from the intent's rationale.
- bundle-header: `command` names the writing command, `networkMagic` is the
  intent's network magic.
- bundle-signers: `signers` lists one enterprise address (network of the
  intent) per payment key that must sign: every required signer of the body
  and the payment key hash of every spent or collateral input held at a
  key-hash address. No duplicates. Script-held inputs add no signer.
- bundle-producers: through a producer source, the writer asks for the
  transaction producing every spending, collateral and reference input. When
  every one is served, the bundle is version 2 with `producers` (each served
  transaction once, identity = hash of its body bytes as carried). When any is
  not served, the bundle is version 1 without `producers`, and exactly one line
  on stderr names the first reference that was not served.
- live-source: the producer source tx-build uses is built only from the node
  and the indexer it already uses. Neither serves transactions today, so a live
  build writes version 1 (Limits below).

## Rejection behaviour

- A build that fails or fails validation writes no bundle file (exit as today).
- A spent or collateral input whose output cannot be resolved to an address is
  an error that writes no bundle (never a silently shorter signer list).

## Observable success

- A bundle from a fixture intent passes `cwt bundle check` (608e0f6).
- The v2 writer, fed the epic fixture transaction a9b36924… and its 15
  producers through a test producer source, passes `cwt bundle check` with
  `ok: transactions=1 signers=3 networkMagic=764824073`.
- Devnet: tx-build --bundle → cwt sign for each signer → attach-witness →
  submit lands the transaction; omitting the fee wallet's witness makes the
  submit fail.

## Non-goals

- Replacing tx-sign / attach-witness / submit in the operator flow.
- Rule set packages, evidence-backed reads.
- A live producer source (follow-up filed by the epic owner).
- Base-address signers (enterprise addresses only).

## Limits (to be stated in the PR body)

No live build writes version 2 yet: N2C serves no transactions, and the
indexer serves UTxOs and only treasury summaries. Decision A-001 (epic owner).
