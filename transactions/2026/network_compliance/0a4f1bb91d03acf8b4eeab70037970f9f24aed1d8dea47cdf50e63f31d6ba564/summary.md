# Cyber Castellum invoice #3559 — November 2026 acceptance cycle

Status: submitted and confirmed on Cardano mainnet at 2026-12-04T11:27:50+00:00. Both required owner signatures are present. Final live inspection and phase-1 validation with cardano-tx-tools 0.2.3.0 passed immediately before the user-authorized submission. The on-chain transaction CBOR is byte-identical to the signed artifact. Six parent transactions were fetched and their body hashes verified against their txids.

- Invoice #3559 dated November 5, 2026 bills October 2026 work, Milestone 7, $18,750; payment 18,750 USDM to the established Crypto Accounting Group payee. The invoice's billing period reads "Octobrer 2026" (misspelling); the invoice PDF is archived unchanged.
- Accepted at the monthly review of November 5, 2026. Description and justification name the November review month, following the convention of every previous cycle (#3528 July work → August, #3536 August work → September, #3546 September work → October).
- Treasury spending inputs: `559ac05b39826991026a9b011f0ce380d9b9919fbc0118ddce043e2185c6b556#1` (21,000 USDM plus 1.189560 ADA) and `1296fd57bd8b52495d23acd6eaa2fc727e961894faba29e331b122336a54993e#0` (2,500 USDM plus 199,561.651144 ADA). Continuing output: 199,561.651144 ADA plus 4,750 USDM.
- The 21,000 USDM input was created by transaction `559ac05b…` (2026-11-06 23:03:16 UTC): a disburse from the middleware scope treasury to the network_compliance treasury, described on chain as "Send 21000 USDM to cover for the Whitehacking contract in October" with justification "Contingency reallocation". That transaction has no archive entry in this repository.
- Beneficiary receives 18,750 USDM plus 1.189560 ADA minimum output coin, funded by treasury.
- Wallet spending/collateral input: `1296fd57…#2`; 8.859641 ADA. Wallet change 8.342891 ADA, fee 0.516750 ADA.
- Total collateral: 0.775125 ADA. Collateral return: 8.084516 ADA, only on failure path.
- Required witnessed owners: network_compliance `8bd03209d227956aaf9670751e0aa2057b51c1537a43f155b24fb1c1` (also wallet payment key) and ops_and_use_cases `f3ab64b0f97dcf0f91232754603283df5d75a1201337432c04d23e2e`. Both signatures were verified against the transaction id (`witness-verification-*.txt`, each with a tampered-id control that fails).
- Expiry, exclusive: slot 204915193; 2026-12-05 14:38:04 UTC.
- Builder: released amaru-treasury-tx 0.2.22.0 with `--indexer-url` (UTxO reads from the treasury API indexer). Live socket /srv/prod-hot/cardano/mainnet/ipc/node.socket, mainnet magic 764824073. Three redeemers re-evaluated during the build, none failed.
- Changes from the October payment (`previous-month-signed.diff.txt`; tx-diff does not cover metadata, so the intents are compared in `previous-month-intent.diff.txt`): treasury inputs (two now, leaving 4,750 USDM), wallet and collateral input, fee +69,136 lovelace (a second script input), collateral, wallet change, expiry; metadata month wording, invoice reference (#3559) and cycle review reference. Payee output, amount, signers, reference inputs and the other three references are unchanged. The same comparison against the September payment is in `two-months-back-*.diff.txt`.
- Invoice and review PDFs are archived under supporting-documents/ with SHA256 checksums; their IPFS CIDs (invoice `bafybeib4iaahvgw4k7smncobijqr74jxjrva5zmg75i3dzvew7u6fsjx54`, review `bafybeihfv7svgqsu4mgg7wtlc7jfohneqyhoymhgkuitxvit6t62dkja6a`) were recomputed from the PDFs and from the bytes served by the Pinata gateway and match. The three other referenced documents were fetched from the same gateway and their CIDs recomputed; all match.

## Receiver and amount

The treasury scripts do not enforce the destination (a copy with the payee output reduced still passes script evaluation), so receiver and amount were checked off chain:

- Output 1, decoded with cardano-cli, pays `addr1q8qrds2nnx7clx3kcpp2l0eu45twmdcahsfu9m0xcwy59j6xz3vs0hnfaz9nhje8z34kfnds4jyk7hs6dnrag6e2lfgqtyf4rl`: 18,750,000,000 units of policy `c48cbb3d5e57ed56e276bc45f99ab39abe94e6cd7ac39fb402da47ad` asset `0014df105553444d` (18,750.000000 USDM) plus 1.189560 ADA.
- That address equals the registered payee `crypto_accounting_group` in `vendors.yaml`, the address confirmed by the payee in the pinned address-of-record email of 2026-05-21 (SPF, DKIM and DMARC recorded as pass; scope: Antithesis and Whitehacking invoices), and the receiver of the September and October payments on chain.
- Amount: invoice "Total Due $18,750.00"; cycle review "18750 $"; transaction 18,750.000000 USDM. Treasury outflow is exactly 18,750 USDM (23,500 in, 4,750 back).

## Independent checks

- `pre-submit-brief.md`: written by a reviewer that read only the files on disk; value conservation exact, signers match the on-chain scopes datum, witnesses valid, documents match their CIDs, recommendation GO. Its residual items were each followed up as listed below.
- Script evaluation (`ogmios-evaluate.txt`): a separate mainnet Ogmios v6.14.0 evaluated all three redeemers with budgets equal to the declared ones (628,656/207,592,926, 637,044/212,843,880 and 249,185/84,776,168). Copies with the treasury change reduced by 1 USDM, or with the second required signer replaced by a non-owner key, fail evaluation.
- Fee and script data hash: tx-validate accepts this transaction and rejects copies with a mutated fee (`FeeTooSmallUTxO`) or script data hash (`ScriptIntegrityHashMismatch`); the ledger minimum fee is 512,306 lovelace against 516,750 paid.
- After this payment the network_compliance treasury holds 5,019.421791 USDM and 409,156.632509 ADA in total; the new treasury output is `0a4f1bb9…#0` (4,750 USDM).
- Scratch directory paths in `prepare.sh`, `build.log`, `wizard.log`, `artefacts.sha256` and `submitted-log-completeness.json` were rewritten to the `/tmp` prefix for publication; nothing else in those files changed.

## On-chain receipt

- Transaction: `0a4f1bb91d03acf8b4eeab70037970f9f24aed1d8dea47cdf50e63f31d6ba564`
- Block: `2b99d8dfcb43211e9e8cbad1dfdb93b85e06aba066344b55bdc35b3202e6afc4` (height 14284962)
- Slot: 204817379 (epoch 671)
- Block time (UTC): 2026-12-04T11:27:50+00:00
- Fee: 516750 lovelace (0.516750 ADA)
- Contract valid: true (the success-path outputs exist, including the treasury output `0a4f1bb9…#0`)
- Explorer: https://cardanoscan.io/transaction/0a4f1bb91d03acf8b4eeab70037970f9f24aed1d8dea47cdf50e63f31d6ba564
- Submission receipt: `submit.log`, `submitted.json`
- On-chain evidence: `on-chain-transaction.json`, `on-chain-tx.hex`
- Exact signed file SHA256: `3f88544fcaa515de7e963ddfd00736c15203ab48634a31c7e5581319336970b5`
