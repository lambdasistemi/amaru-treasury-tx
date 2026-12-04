# Pre-submit brief: Cyber Castellum invoice #3559 (November 2026 cycle)

Review time 2026-12-04 10:36 UTC; chain tip slot 204814265. Read-only; nothing signed, pinned or submitted.

## Recommendation: GO

Every check that was run passed, and no two artefacts disagree. Submit before **2026-12-05 14:38:04 UTC** (validity upper bound, slot 204915193, exclusive). About 28 hours remain.

## 1. What it does

The transaction spends two `network_compliance` treasury UTxOs. It pays **18,750 USDM plus 1.189560 ADA** (minimum-ADA, funded by the treasury) to the registered Crypto Accounting Group (CAG) payee for Cyber Castellum invoice #3559, which bills October 2026 work (Milestone 7). It returns **4,750 USDM** to the treasury. The fee is paid from the network_compliance owner's wallet.

## 2. Ledger (txid 0a4f1bb91d03acf8b4eeab70037970f9f24aed1d8dea47cdf50e63f31d6ba564)

| | UTxO / address | lovelace | USDM |
|---|---|---|---|
| in | 1296fd57…993e#0 (treasury) | 199,561,651,144 | 2,500.000000 |
| in | 559ac05b…b556#1 (treasury) | 1,189,560 | 21,000.000000 |
| in | 1296fd57…993e#2 (wallet, key 8bd03209…) | 8,859,641 | 0 |
| out 0 | treasury addr1xyezq8…thzgk | 199,561,651,144 | 4,750.000000 |
| out 1 | CAG addr1q8qrds2…tyf4rl | 1,189,560 | 18,750.000000 |
| out 2 | wallet change | 8,342,891 | 0 |
| fee | | 516,750 | |

- Lovelace: 208,421,700,345 in = 208,421,700,345 out + fee. USDM: 23,500 in = 23,500 out. Both balance exactly.
- Collateral: 1296fd57#2, total 775,125 (exactly 150% of the fee), return 8,084,516. These sum to the input.
- Reference inputs: scopes 11ace24a#0, permissions 25ba96f5#2, treasury script 810bfcbd#0, registry e7b395a9#2. Withdrawal of 0 from the permissions reward account a64d1b9e…. No mint, certificates or votes.
- Input values come from the treasury indexer (`treasury-inspect`) and the decoded October transaction. `tx-validate` resolved all 7 inputs from the node, so all are unspent now.

## 3. Payee and amount

- Output 1 bytes are `01c036c1…afa50`. Decoded, this equals the vendors.yaml `crypto_accounting_group.onchain_address`, and it is byte-identical to output 1 of the October (1296fd57) payment. `tx-diff` against October shows no change to output 1.
- Amount: 18,750,000,000 base units = 18,750 USDM. The invoice PDF says "Total Due $18,750.00", and the review PDF says "Send Invoice with the following amount: 18750 $". The amounts match exactly.

## 4. Metadata (label 1694)

- The auxiliary data hash in the body matches the blake2b-256 hash of the auxiliary data.
- Recomputed CIDv1 values: the invoice PDF gives `bafybeib4iaahvg…sjx54` and the review PDF gives `bafybeihfv7svgq…kja6a`. Both equal the on-chain references.
- The other three references (the CAG contract, the CAG address proof and the Cyber Castellum contract) equal the vendors.yaml CIDs and the CIDs used in the September and October payments.
- Labels use the canonical legal names. All 5 evidence slots required for a periodic, non-NDA beneficiary are present.
- The decoded metadata differs from October only in the month word (October to November), the invoice number (#3546 to #3559), and the two PDF CIDs. The September-to-October diff has the same shape.
- The series is consistent:

| Invoice | Work billed | Milestone | Review | Month in metadata |
|---|---|---|---|---|
| #3536 | August | 5 | September | September |
| #3546 | September | 6 | 19 October | October |
| #3559 | October | 7 | 5 November | November |

## 5. Signers

- The required signers are 8bd03209… and f3ab64b0…. The on-chain scopes datum (11ace24a#0, holding the "amaru 2026 scopes" token) names 8bd03209… as the network_compliance owner and f3ab64b0… as the ops_and_use_cases owner. I checked this by decoding the archived parent transaction, whose body hash equals 11ace24a….
- permissions.md says a disburse needs the scope owner plus one other scope owner. This transaction meets that.
- Vkey witnesses: ab71c52f… hashes to 8bd03209…, and f127c082… hashes to f3ab64b0…. Both Ed25519 signatures are **valid** over the txid (checked with PyNaCl). The detached files in answers/ are byte-identical to the embedded witnesses.
- The unsigned and signed transactions have the same body hash.
- `tx-validate` on the signed hex returned exit 0, `structurally_clean`, `structural_failures: []`, `witness_completeness_count: 0`.

## 6. Risk checks

- The fee is 516,750, versus 447,614 (October) and 448,485 (September). The +69k is explained by a second script-spent treasury input, which adds a third redeemer. Total execution units are 1.51M memory and 505M steps.
- The wallet input is also the collateral (pure ADA), as in previous cycles.
- Both spend redeemers carry the same disbursed value. Value conservation shows nothing leaves the treasury beyond the 18,750 USDM and 1.18956 ADA.
- Cosmetic: the invoice's billing period is misspelled "Octobrer 2026", and a stray "[42]" appears on it. Neither affects the amount, the period or the parties.

## 7. Provenance

- Builder: amaru-treasury-tx 0.2.22.0. September and October were built with 0.2.21.2.
- txid 0a4f1bb91d03acf8b4eeab70037970f9f24aed1d8dea47cdf50e63f31d6ba564: computed independently with blake2b, and confirmed by `cardano-cli conway transaction txid`.
- sha256(signed-tx.hex) = `3f88544fcaa515de7e963ddfd00736c15203ab48634a31c7e5581319336970b5`. The envelope's cborHex equals the hex file.

## 8. Residual doubts (not resolved)

1. **Phase-2 was not independently re-run.** `tx-validate` checks structure only. Script success rests on build.log ("re-evaluated 3 redeemers, 0 failed").
2. **Where the 21,000 USDM UTxO (559ac05b#1) came from is not documented.** It sits at the treasury address according to the indexer and the node. However, the origin/main archive ends at 2026-10-27 and has no record of this top-up or swap, so I could not trace it.
3. **IPFS availability was not checked.** I did not fetch from any gateway or pinning service.
4. **The three non-PDF reference documents were checked only against registered CIDs.** Their contents were not recomputed.
5. **The constitution's manual amount cross-check is a human step before signing.** My comparison matches, but I cannot confirm the operator did theirs before signing.
6. **Script-data-hash and minimum-fee checks were not done separately.** I relied on `tx-validate` reporting no structural failures.
