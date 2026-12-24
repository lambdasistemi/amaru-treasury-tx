# amaru-treasury-tx dependency graph

Computed from the Nix flake closure + `cabal.project` `source-repository-package` entries at locked revisions. Every edge is pinned to an exact commit hash.

## Repositories

| Repo | Owner | Description |
|------|-------|-------------|
| [**amaru-treasury-tx**](https://github.com/lambdasistemi/amaru-treasury-tx/tree/main) | lambdasistemi | Build Amaru treasury transactions (disburse, reorganize, withdraw) |
| [**cardano-ledger-read**](https://github.com/cardano-foundation/cardano-ledger-read/tree/34d0767bd5c3) | cardano-foundation | Read Cardano block data, parametrized by era |
| [**browser-json-tree**](https://github.com/lambdasistemi/browser-json-tree/tree/970657fd5152) | lambdasistemi | Typed Halogen renderer + click behaviour for collapsible JSON trees |
| [**cardano-ledger-rdf**](https://github.com/lambdasistemi/cardano-ledger-rdf/tree/27b68fc0f8ed) | lambdasistemi | Cardano transaction graph and RDF tools |
| [**cardano-multisig**](https://github.com/lambdasistemi/cardano-multisig/tree/ecac19717cd1) | lambdasistemi | Permissionless, stateful backend that coordinates witness collection over Conway transactions — signature-authorized, accountless, self-cleaning. Milestone 1: required_signers multisig. |
| [**cardano-node-clients**](https://github.com/lambdasistemi/cardano-node-clients/tree/a20865822a97) | lambdasistemi | Haskell clients for Cardano node mini-protocols (N2C + N2N) |
| [**cardano-tx-tools**](https://github.com/lambdasistemi/cardano-tx-tools/tree/2bd36e28ce3f) | lambdasistemi | Cardano transaction tooling: builder, structural diff, blueprint decoding. Uses cardano-node-clients but is not a node client. |
| [**cardano-utxo-csmt**](https://github.com/lambdasistemi/cardano-utxo-csmt/tree/f4772f73dde0) | lambdasistemi | HTTP service maintaining a Compact Sparse Merkle Tree over Cardano's UTxO set for efficient inclusion proofs |
| [**cardano-wallet-tools**](https://github.com/lambdasistemi/cardano-wallet-tools/tree/608e0f666666) | lambdasistemi | Operator wallet-UTxO toolkit + PureScript CIP-30 browser wallet: trust-minimized resolution, coin/collateral selection, consolidation, balancing over cardano-tx-tools |
| [**chain-follower**](https://github.com/lambdasistemi/chain-follower/tree/d592a5015f8d) | lambdasistemi | Abstract chain follower types — Follower, Intersector, ProgressOrRewind |
| [**contra-tracer-contrib**](https://github.com/lambdasistemi/contra-tracer-contrib/tree/f0518e871391) | lambdasistemi | Utility modules for contra-tracer: file logging, thread-safe wrappers, timestamps, throttling, and more |
| [**github-release-check**](https://github.com/lambdasistemi/github-release-check/tree/d90131112a4d) | lambdasistemi | Haskell library: check GitHub Releases API for newer versions of a CLI and print an update banner. Cache-aware, opt-out via env var, silent on failure. |
| [**haskell-lockness**](https://github.com/lambdasistemi/haskell-lockness/tree/e53b1be890f8) | lambdasistemi | The Lockness chain-reading seam in Haskell: the typed interface Singular and cardano-keri consume, the Lockness data format codec, and one backend per ledger provider |
| [**haskell-mts**](https://github.com/lambdasistemi/haskell-mts/tree/ab15f7b2dea7) | lambdasistemi | Merkle Trees implementation in Haskell with persistent storage and Merkle proofs |
| [**rocksdb-haskell**](https://github.com/lambdasistemi/rocksdb-haskell/tree/a3e86b39f951) | lambdasistemi | RocksDB Haskell Bindings |
| [**rocksdb-kv-transactions**](https://github.com/lambdasistemi/rocksdb-kv-transactions/tree/e2e77579888e) | lambdasistemi | RocksDB backend for key-value transactions |
| [**singular**](https://github.com/lambdasistemi/singular/tree/6193aa6537b4) | lambdasistemi | A permissionless registry on Cardano for unique identities and independent application state. |
| [**aiken-codegen**](https://github.com/paolino/aiken-codegen/tree/74f364c10e93) | paolino | Haskell DSL for generating Aiken source code |
| [**dev-assets**](https://github.com/paolino/dev-assets/tree/60fcec8ed6ec) | paolino | Actions for haskell, nix and mkdocs workflows |
| [**purescript-overlay**](https://github.com/paolino/purescript-overlay/tree/e1f4cc532a84) | paolino | PureScript core tools in Nix |
| [**amaru-treasury**](https://github.com/pragma-org/amaru-treasury/tree/fb1937964196) | pragma-org | A smart contract for managing Amaru's treasury  |

## Flake inputs

### amaru-treasury-tx (root)

| Input | Target | Type | Source |
|-------|--------|------|--------|
| `browser-json-tree` | lambdasistemi/browser-json-tree `970657fd5152` | flake | [flake.nix](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/flake.nix) |
| `cardano-multisig` | lambdasistemi/cardano-multisig `ecac19717cd1` | flake | [flake.nix](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/flake.nix) |
| `cardano-wallet-tools` | lambdasistemi/cardano-wallet-tools `608e0f666666` | flake | [flake.nix](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/flake.nix) |
| `dev-assets` | paolino/dev-assets (see `flake.lock`) | flake | [flake.nix](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/flake.nix) |
| `purescript-overlay` | paolino/purescript-overlay `e1f4cc532a84` | flake | [flake.nix](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/flake.nix) |
| `amaru-treasury` | pragma-org/amaru-treasury `fb1937964196` | flake | [flake.nix](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/flake.nix) |

### lambdasistemi/cardano-multisig @ `ecac19717cd1`

| Input | Target | Type | Source |
|-------|--------|------|--------|
| `mkdocs` | paolino/dev-assets `60fcec8ed6ec` | flake | [flake.nix](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/flake.nix) |

### lambdasistemi/cardano-wallet-tools @ `608e0f666666`

| Input | Target | Type | Source |
|-------|--------|------|--------|
| `singular` | lambdasistemi/singular `6193aa6537b4` | flake | [flake.nix](https://github.com/lambdasistemi/cardano-wallet-tools/blob/608e0f666666/flake.nix) |
| `dev-assets` | paolino/dev-assets `03598aca12f5` | flake | [flake.nix](https://github.com/lambdasistemi/cardano-wallet-tools/blob/608e0f666666/flake.nix) |
| `mkdocs` | paolino/dev-assets `60fcec8ed6ec` | flake | [flake.nix](https://github.com/lambdasistemi/cardano-wallet-tools/blob/608e0f666666/flake.nix) |

### lambdasistemi/singular @ `6193aa6537b4`

| Input | Target | Type | Source |
|-------|--------|------|--------|
| `dev-assets-mkdocs` | paolino/dev-assets `a9d7371c1118` | flake | [flake.nix](https://github.com/lambdasistemi/singular/blob/6193aa6537b4/flake.nix) |
| `dev-assets` | paolino/dev-assets `ecc41cee5d4c` | flake | [flake.nix](https://github.com/lambdasistemi/singular/blob/6193aa6537b4/flake.nix) |

## Cabal source-repository-package

### lambdasistemi/amaru-treasury-tx @ `main`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:73](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L73) |
| lambdasistemi/cardano-ledger-rdf | `27b68fc0f8ed` | [cabal.project:36](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L36) |
| lambdasistemi/cardano-node-clients | `a20865822a97` | [cabal.project:46](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L46) |
| lambdasistemi/cardano-tx-tools | `2bd36e28ce3f` | [cabal.project:25](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L25) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [cabal.project:55](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L55) |
| lambdasistemi/github-release-check | `d90131112a4d` | [cabal.project:100](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L100) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:67](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L67) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:61](https://github.com/lambdasistemi/amaru-treasury-tx/blob/main/cabal.project#L61) |

### lambdasistemi/cardano-ledger-rdf @ `330822e16712`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| lambdasistemi/cardano-tx-tools | `f5bed571f5c7` | [cabal.project:60](https://github.com/lambdasistemi/cardano-ledger-rdf/blob/330822e16712/cabal.project#L60) |

### lambdasistemi/cardano-multisig @ `ecac19717cd1`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:59](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L59) |
| lambdasistemi/cardano-node-clients | `e4b01cb9efdf` | [cabal.project:71](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L71) |
| lambdasistemi/cardano-tx-tools | `631f1341fde6` | [cabal.project:77](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L77) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [cabal.project:35](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L35) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [cabal.project:41](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L41) |
| lambdasistemi/contra-tracer-contrib | `f0518e871391` | [cabal.project:65](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L65) |
| lambdasistemi/github-release-check | `d90131112a4d` | [cabal.project:83](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L83) |
| lambdasistemi/haskell-mts | `ab15f7b2dea7` | [cabal.project:47](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L47) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:23](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L23) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:29](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L29) |
| paolino/aiken-codegen | `74f364c10e93` | [cabal.project:53](https://github.com/lambdasistemi/cardano-multisig/blob/ecac19717cd1/cabal.project#L53) |

### lambdasistemi/cardano-node-clients @ `0f44f49c6d7e`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:41](https://github.com/lambdasistemi/cardano-node-clients/blob/0f44f49c6d7e/cabal.project#L41) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [cabal.project:23](https://github.com/lambdasistemi/cardano-node-clients/blob/0f44f49c6d7e/cabal.project#L23) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:35](https://github.com/lambdasistemi/cardano-node-clients/blob/0f44f49c6d7e/cabal.project#L35) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:29](https://github.com/lambdasistemi/cardano-node-clients/blob/0f44f49c6d7e/cabal.project#L29) |

### lambdasistemi/cardano-node-clients @ `a20865822a97`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `242c5c856f51` | [cabal.project:45](https://github.com/lambdasistemi/cardano-node-clients/blob/a20865822a97/cabal.project#L45) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [cabal.project:27](https://github.com/lambdasistemi/cardano-node-clients/blob/a20865822a97/cabal.project#L27) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:39](https://github.com/lambdasistemi/cardano-node-clients/blob/a20865822a97/cabal.project#L39) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:33](https://github.com/lambdasistemi/cardano-node-clients/blob/a20865822a97/cabal.project#L33) |

### lambdasistemi/cardano-node-clients @ `ca86f11d27b3`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:41](https://github.com/lambdasistemi/cardano-node-clients/blob/ca86f11d27b3/cabal.project#L41) |
| lambdasistemi/chain-follower | `371b5930976a` | [cabal.project:23](https://github.com/lambdasistemi/cardano-node-clients/blob/ca86f11d27b3/cabal.project#L23) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:35](https://github.com/lambdasistemi/cardano-node-clients/blob/ca86f11d27b3/cabal.project#L35) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:29](https://github.com/lambdasistemi/cardano-node-clients/blob/ca86f11d27b3/cabal.project#L29) |

### lambdasistemi/cardano-node-clients @ `e4b01cb9efdf`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:41](https://github.com/lambdasistemi/cardano-node-clients/blob/e4b01cb9efdf/cabal.project#L41) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [cabal.project:23](https://github.com/lambdasistemi/cardano-node-clients/blob/e4b01cb9efdf/cabal.project#L23) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:35](https://github.com/lambdasistemi/cardano-node-clients/blob/e4b01cb9efdf/cabal.project#L35) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:29](https://github.com/lambdasistemi/cardano-node-clients/blob/e4b01cb9efdf/cabal.project#L29) |

### lambdasistemi/cardano-tx-tools @ `2bd36e28ce3f`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:69](https://github.com/lambdasistemi/cardano-tx-tools/blob/2bd36e28ce3f/cabal.project#L69) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [cabal.project:30](https://github.com/lambdasistemi/cardano-tx-tools/blob/2bd36e28ce3f/cabal.project#L30) |
| lambdasistemi/chain-follower | `371b5930976a` | [cabal.project:51](https://github.com/lambdasistemi/cardano-tx-tools/blob/2bd36e28ce3f/cabal.project#L51) |
| lambdasistemi/github-release-check | `d90131112a4d` | [cabal.project:41](https://github.com/lambdasistemi/cardano-tx-tools/blob/2bd36e28ce3f/cabal.project#L41) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:63](https://github.com/lambdasistemi/cardano-tx-tools/blob/2bd36e28ce3f/cabal.project#L63) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:57](https://github.com/lambdasistemi/cardano-tx-tools/blob/2bd36e28ce3f/cabal.project#L57) |

### lambdasistemi/cardano-tx-tools @ `56918f33ba74`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:58](https://github.com/lambdasistemi/cardano-tx-tools/blob/56918f33ba74/cabal.project#L58) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [cabal.project:30](https://github.com/lambdasistemi/cardano-tx-tools/blob/56918f33ba74/cabal.project#L30) |
| lambdasistemi/chain-follower | `371b5930976a` | [cabal.project:40](https://github.com/lambdasistemi/cardano-tx-tools/blob/56918f33ba74/cabal.project#L40) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:52](https://github.com/lambdasistemi/cardano-tx-tools/blob/56918f33ba74/cabal.project#L52) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:46](https://github.com/lambdasistemi/cardano-tx-tools/blob/56918f33ba74/cabal.project#L46) |

### lambdasistemi/cardano-tx-tools @ `631f1341fde6`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:69](https://github.com/lambdasistemi/cardano-tx-tools/blob/631f1341fde6/cabal.project#L69) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [cabal.project:30](https://github.com/lambdasistemi/cardano-tx-tools/blob/631f1341fde6/cabal.project#L30) |
| lambdasistemi/chain-follower | `371b5930976a` | [cabal.project:51](https://github.com/lambdasistemi/cardano-tx-tools/blob/631f1341fde6/cabal.project#L51) |
| lambdasistemi/github-release-check | `d90131112a4d` | [cabal.project:41](https://github.com/lambdasistemi/cardano-tx-tools/blob/631f1341fde6/cabal.project#L41) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:63](https://github.com/lambdasistemi/cardano-tx-tools/blob/631f1341fde6/cabal.project#L63) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:57](https://github.com/lambdasistemi/cardano-tx-tools/blob/631f1341fde6/cabal.project#L57) |

### lambdasistemi/cardano-tx-tools @ `f5bed571f5c7`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:69](https://github.com/lambdasistemi/cardano-tx-tools/blob/f5bed571f5c7/cabal.project#L69) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [cabal.project:30](https://github.com/lambdasistemi/cardano-tx-tools/blob/f5bed571f5c7/cabal.project#L30) |
| lambdasistemi/chain-follower | `371b5930976a` | [cabal.project:51](https://github.com/lambdasistemi/cardano-tx-tools/blob/f5bed571f5c7/cabal.project#L51) |
| lambdasistemi/github-release-check | `d90131112a4d` | [cabal.project:41](https://github.com/lambdasistemi/cardano-tx-tools/blob/f5bed571f5c7/cabal.project#L41) |
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:63](https://github.com/lambdasistemi/cardano-tx-tools/blob/f5bed571f5c7/cabal.project#L63) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:57](https://github.com/lambdasistemi/cardano-tx-tools/blob/f5bed571f5c7/cabal.project#L57) |

### lambdasistemi/cardano-utxo-csmt @ `f4772f73dde0`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| cardano-foundation/cardano-ledger-read | `34d0767bd5c3` | [cabal.project:49](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L49) |
| lambdasistemi/cardano-node-clients | `0f44f49c6d7e` | [cabal.project:61](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L61) |
| lambdasistemi/cardano-tx-tools | `56918f33ba74` | [cabal.project:67](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L67) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [cabal.project:73](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L73) |
| lambdasistemi/contra-tracer-contrib | `f0518e871391` | [cabal.project:55](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L55) |
| lambdasistemi/haskell-mts | `9a5106790759` | [cabal.project:31](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L31) |
| lambdasistemi/rocksdb-haskell | `85977e8673f1` | [cabal.project:25](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L25) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:43](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L43) |
| paolino/aiken-codegen | `74f364c10e93` | [cabal.project:37](https://github.com/lambdasistemi/cardano-utxo-csmt/blob/f4772f73dde0/cabal.project#L37) |

### lambdasistemi/cardano-wallet-tools @ `608e0f666666`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| lambdasistemi/cardano-ledger-rdf | `330822e16712` | [cabal.project:21](https://github.com/lambdasistemi/cardano-wallet-tools/blob/608e0f666666/cabal.project#L21) |
| lambdasistemi/haskell-lockness | `e53b1be890f8` | [cabal.project:12](https://github.com/lambdasistemi/cardano-wallet-tools/blob/608e0f666666/cabal.project#L12) |

### lambdasistemi/chain-follower @ `371b5930976a`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:17](https://github.com/lambdasistemi/chain-follower/blob/371b5930976a/cabal.project#L17) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:11](https://github.com/lambdasistemi/chain-follower/blob/371b5930976a/cabal.project#L11) |

### lambdasistemi/chain-follower @ `d592a5015f8d`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:17](https://github.com/lambdasistemi/chain-follower/blob/d592a5015f8d/cabal.project#L17) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [cabal.project:11](https://github.com/lambdasistemi/chain-follower/blob/d592a5015f8d/cabal.project#L11) |

### lambdasistemi/haskell-mts @ `9a5106790759`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| paolino/aiken-codegen | `74f364c10e93` | [cabal.project:24](https://github.com/lambdasistemi/haskell-mts/blob/9a5106790759/cabal.project#L24) |
| paolino/rocksdb-haskell | `a3e86b39f951` | [cabal.project:12](https://github.com/lambdasistemi/haskell-mts/blob/9a5106790759/cabal.project#L12) |
| paolino/rocksdb-kv-transactions | `0888387a5de8` | [cabal.project:18](https://github.com/lambdasistemi/haskell-mts/blob/9a5106790759/cabal.project#L18) |

### lambdasistemi/haskell-mts @ `ab15f7b2dea7`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| paolino/aiken-codegen | `74f364c10e93` | [cabal.project:24](https://github.com/lambdasistemi/haskell-mts/blob/ab15f7b2dea7/cabal.project#L24) |
| paolino/rocksdb-haskell | `a3e86b39f951` | [cabal.project:12](https://github.com/lambdasistemi/haskell-mts/blob/ab15f7b2dea7/cabal.project#L12) |
| paolino/rocksdb-kv-transactions | `0888387a5de8` | [cabal.project:18](https://github.com/lambdasistemi/haskell-mts/blob/ab15f7b2dea7/cabal.project#L18) |

### lambdasistemi/rocksdb-kv-transactions @ `e2e77579888e`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| lambdasistemi/rocksdb-haskell | `a3e86b39f951` | [cabal.project:5](https://github.com/lambdasistemi/rocksdb-kv-transactions/blob/e2e77579888e/cabal.project#L5) |

### paolino/rocksdb-kv-transactions @ `0888387a5de8`

| Dependency | Locked tag | Source |
|------------|-----------|--------|
| paolino/rocksdb-haskell | `a3e86b39f951` | [cabal.project:5](https://github.com/paolino/rocksdb-kv-transactions/blob/0888387a5de8/cabal.project#L5) |

## ⚠️ Pin skew

The same dependency is pinned to different revisions by different declarers. Because `source-repository-package` entries are flattened at the root, **the root's pin wins** — any dependency declaring a different rev is silently built against the root's.

### cardano-foundation/cardano-ledger-read

Effective (root pin): [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3)

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/amaru-treasury-tx | `main` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-multisig | `ecac19717cd1` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-node-clients | `0f44f49c6d7e` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-node-clients | `a20865822a97` | [`242c5c856f51`](https://github.com/cardano-foundation/cardano-ledger-read/commit/242c5c856f51aebe17f2d39b2320df6de1c05293) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-node-clients | `e4b01cb9efdf` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-tx-tools | `2bd36e28ce3f` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-tx-tools | `56918f33ba74` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-tx-tools | `631f1341fde6` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-tx-tools | `f5bed571f5c7` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [`34d0767bd5c3`](https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3648ab77ecbc00db0ad0a2a5316a5) |

### lambdasistemi/cardano-ledger-rdf

Effective (root pin): [`27b68fc0f8ed`](https://github.com/lambdasistemi/cardano-ledger-rdf/commit/27b68fc0f8ed)

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/amaru-treasury-tx | `main` | [`27b68fc0f8ed`](https://github.com/lambdasistemi/cardano-ledger-rdf/commit/27b68fc0f8eda2f8b2f66db7728781888e60bbea) |
| lambdasistemi/cardano-wallet-tools | `608e0f666666` | [`330822e16712`](https://github.com/lambdasistemi/cardano-ledger-rdf/commit/330822e16712d4481c21da5169927623009d4764) |

### lambdasistemi/cardano-node-clients

Effective (root pin): [`a20865822a97`](https://github.com/lambdasistemi/cardano-node-clients/commit/a20865822a97)

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/amaru-treasury-tx | `main` | [`a20865822a97`](https://github.com/lambdasistemi/cardano-node-clients/commit/a20865822a976ad302c2f9dbd502a8ba03e3a0c2) |
| lambdasistemi/cardano-multisig | `ecac19717cd1` | [`e4b01cb9efdf`](https://github.com/lambdasistemi/cardano-node-clients/commit/e4b01cb9efdf88e99934cf7a09fed0e25bad1019) |
| lambdasistemi/cardano-tx-tools | `2bd36e28ce3f` | [`ca86f11d27b3`](https://github.com/lambdasistemi/cardano-node-clients/commit/ca86f11d27b34e37d3814e4d3c3d66e256400403) |
| lambdasistemi/cardano-tx-tools | `56918f33ba74` | [`ca86f11d27b3`](https://github.com/lambdasistemi/cardano-node-clients/commit/ca86f11d27b34e37d3814e4d3c3d66e256400403) |
| lambdasistemi/cardano-tx-tools | `631f1341fde6` | [`ca86f11d27b3`](https://github.com/lambdasistemi/cardano-node-clients/commit/ca86f11d27b34e37d3814e4d3c3d66e256400403) |
| lambdasistemi/cardano-tx-tools | `f5bed571f5c7` | [`ca86f11d27b3`](https://github.com/lambdasistemi/cardano-node-clients/commit/ca86f11d27b34e37d3814e4d3c3d66e256400403) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [`0f44f49c6d7e`](https://github.com/lambdasistemi/cardano-node-clients/commit/0f44f49c6d7ecf84e8e93750a3bcd9987310690e) |

### lambdasistemi/cardano-tx-tools

Effective (root pin): [`2bd36e28ce3f`](https://github.com/lambdasistemi/cardano-tx-tools/commit/2bd36e28ce3f)

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/amaru-treasury-tx | `main` | [`2bd36e28ce3f`](https://github.com/lambdasistemi/cardano-tx-tools/commit/2bd36e28ce3fd8a33ef7f6f78834d45d513ac73f) |
| lambdasistemi/cardano-ledger-rdf | `330822e16712` | [`f5bed571f5c7`](https://github.com/lambdasistemi/cardano-tx-tools/commit/f5bed571f5c783ce3ed2efc797b814f14f22bf9f) |
| lambdasistemi/cardano-multisig | `ecac19717cd1` | [`631f1341fde6`](https://github.com/lambdasistemi/cardano-tx-tools/commit/631f1341fde6e4a11e94b058cf5f2925ffeb9eac) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [`56918f33ba74`](https://github.com/lambdasistemi/cardano-tx-tools/commit/56918f33ba74714fb0bd5fb21e03d24013c54774) |

### lambdasistemi/chain-follower

Effective (root pin): [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d)

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/amaru-treasury-tx | `main` | [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d7edb2d6022936a67a054dfe5329f) |
| lambdasistemi/cardano-multisig | `ecac19717cd1` | [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d7edb2d6022936a67a054dfe5329f) |
| lambdasistemi/cardano-node-clients | `0f44f49c6d7e` | [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d7edb2d6022936a67a054dfe5329f) |
| lambdasistemi/cardano-node-clients | `a20865822a97` | [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d7edb2d6022936a67a054dfe5329f) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [`371b5930976a`](https://github.com/lambdasistemi/chain-follower/commit/371b5930976ac3bb4e8a4ef576d5098d706984ee) |
| lambdasistemi/cardano-node-clients | `e4b01cb9efdf` | [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d7edb2d6022936a67a054dfe5329f) |
| lambdasistemi/cardano-tx-tools | `2bd36e28ce3f` | [`371b5930976a`](https://github.com/lambdasistemi/chain-follower/commit/371b5930976ac3bb4e8a4ef576d5098d706984ee) |
| lambdasistemi/cardano-tx-tools | `56918f33ba74` | [`371b5930976a`](https://github.com/lambdasistemi/chain-follower/commit/371b5930976ac3bb4e8a4ef576d5098d706984ee) |
| lambdasistemi/cardano-tx-tools | `631f1341fde6` | [`371b5930976a`](https://github.com/lambdasistemi/chain-follower/commit/371b5930976ac3bb4e8a4ef576d5098d706984ee) |
| lambdasistemi/cardano-tx-tools | `f5bed571f5c7` | [`371b5930976a`](https://github.com/lambdasistemi/chain-follower/commit/371b5930976ac3bb4e8a4ef576d5098d706984ee) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [`d592a5015f8d`](https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d7edb2d6022936a67a054dfe5329f) |

### lambdasistemi/haskell-mts

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/cardano-multisig | `ecac19717cd1` | [`ab15f7b2dea7`](https://github.com/lambdasistemi/haskell-mts/commit/ab15f7b2dea73165b785c90333bbd09a36528a07) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [`9a5106790759`](https://github.com/lambdasistemi/haskell-mts/commit/9a510679075930bae812fea5f56b47789ce497ca) |

### lambdasistemi/rocksdb-haskell

Effective (root pin): [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f951)

| Declared by | at its own rev | Pins this dep to |
|-------------|----------------|------------------|
| lambdasistemi/amaru-treasury-tx | `main` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-multisig | `ecac19717cd1` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-node-clients | `0f44f49c6d7e` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-node-clients | `a20865822a97` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-node-clients | `ca86f11d27b3` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-node-clients | `e4b01cb9efdf` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-tx-tools | `2bd36e28ce3f` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-tx-tools | `56918f33ba74` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-tx-tools | `631f1341fde6` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-tx-tools | `f5bed571f5c7` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/cardano-utxo-csmt | `f4772f73dde0` | [`85977e8673f1`](https://github.com/lambdasistemi/rocksdb-haskell/commit/85977e8673f171684bf52ccde437db38bb06c478) |
| lambdasistemi/chain-follower | `371b5930976a` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/chain-follower | `d592a5015f8d` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |
| lambdasistemi/rocksdb-kv-transactions | `e2e77579888e` | [`a3e86b39f951`](https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f9510fea54abf734ee84aec33d0d683f) |

## Diagram

```mermaid
graph TD
    classDef haskell fill:#5e5086,stroke:#3d3364,color:#fff
    classDef aiken fill:#e06c3c,stroke:#b34a24,color:#fff
    classDef purescript fill:#1d222d,stroke:#14181f,color:#fff
    classDef nix fill:#7ebae4,stroke:#5a8ab0,color:#000

    amaru_treasury_tx["<a href='https://github.com/lambdasistemi/amaru-treasury-tx/tree/main'>amaru-treasury-tx</a><br/>Build Amaru treasury transactions<br/>(disburse, reorganize, withdraw)<br/><a href='https://github.com/lambdasistemi/amaru-treasury-tx/commit/main'><code>main</code></a>"]:::haskell
    cardano_ledger_read["<a href='https://github.com/cardano-foundation/cardano-ledger-read/tree/34d0767bd5c3'>cardano-ledger-read</a><br/>Read Cardano block data, parametrized by<br/>era<br/><a href='https://github.com/cardano-foundation/cardano-ledger-read/commit/34d0767bd5c3'><code>34d0767bd5c3</code></a>"]:::haskell
    browser_json_tree["<a href='https://github.com/lambdasistemi/browser-json-tree/tree/970657fd5152'>browser-json-tree</a><br/>Typed Halogen renderer + click behaviour<br/>for collapsible JSON trees<br/><a href='https://github.com/lambdasistemi/browser-json-tree/commit/970657fd5152'><code>970657fd5152</code></a>"]:::haskell
    cardano_ledger_rdf["<a href='https://github.com/lambdasistemi/cardano-ledger-rdf/tree/27b68fc0f8ed'>cardano-ledger-rdf</a><br/>Cardano transaction graph and RDF tools<br/><a href='https://github.com/lambdasistemi/cardano-ledger-rdf/commit/27b68fc0f8ed'><code>27b68fc0f8ed</code></a>"]:::haskell
    cardano_multisig["<a href='https://github.com/lambdasistemi/cardano-multisig/tree/ecac19717cd1'>cardano-multisig</a><br/>Permissionless, stateful backend that<br/>coordinates witness collection over<br/>Conway transactions —<br/>signature-authorized, accountless,<br/>self-cleaning. Milestone 1:<br/>required_signers multisig.<br/><a href='https://github.com/lambdasistemi/cardano-multisig/commit/ecac19717cd1'><code>ecac19717cd1</code></a>"]:::haskell
    cardano_node_clients["<a href='https://github.com/lambdasistemi/cardano-node-clients/tree/a20865822a97'>cardano-node-clients</a><br/>Haskell clients for Cardano node<br/>mini-protocols (N2C + N2N)<br/><a href='https://github.com/lambdasistemi/cardano-node-clients/commit/a20865822a97'><code>a20865822a97</code></a>"]:::haskell
    cardano_tx_tools["<a href='https://github.com/lambdasistemi/cardano-tx-tools/tree/2bd36e28ce3f'>cardano-tx-tools</a><br/>Cardano transaction tooling: builder,<br/>structural diff, blueprint decoding.<br/>Uses cardano-node-clients but is not a<br/>node client.<br/><a href='https://github.com/lambdasistemi/cardano-tx-tools/commit/2bd36e28ce3f'><code>2bd36e28ce3f</code></a>"]:::haskell
    cardano_utxo_csmt["<a href='https://github.com/lambdasistemi/cardano-utxo-csmt/tree/f4772f73dde0'>cardano-utxo-csmt</a><br/>HTTP service maintaining a Compact<br/>Sparse Merkle Tree over Cardano's UTxO<br/>set for efficient inclusion proofs<br/><a href='https://github.com/lambdasistemi/cardano-utxo-csmt/commit/f4772f73dde0'><code>f4772f73dde0</code></a>"]:::haskell
    cardano_wallet_tools["<a href='https://github.com/lambdasistemi/cardano-wallet-tools/tree/608e0f666666'>cardano-wallet-tools</a><br/>Operator wallet-UTxO toolkit +<br/>PureScript CIP-30 browser wallet:<br/>trust-minimized resolution,<br/>coin/collateral selection,<br/>consolidation, balancing over<br/>cardano-tx-tools<br/><a href='https://github.com/lambdasistemi/cardano-wallet-tools/commit/608e0f666666'><code>608e0f666666</code></a>"]:::haskell
    chain_follower["<a href='https://github.com/lambdasistemi/chain-follower/tree/d592a5015f8d'>chain-follower</a><br/>Abstract chain follower types —<br/>Follower, Intersector, ProgressOrRewind<br/><a href='https://github.com/lambdasistemi/chain-follower/commit/d592a5015f8d'><code>d592a5015f8d</code></a>"]:::haskell
    contra_tracer_contrib["<a href='https://github.com/lambdasistemi/contra-tracer-contrib/tree/f0518e871391'>contra-tracer-contrib</a><br/>Utility modules for contra-tracer: file<br/>logging, thread-safe wrappers,<br/>timestamps, throttling, and more<br/><a href='https://github.com/lambdasistemi/contra-tracer-contrib/commit/f0518e871391'><code>f0518e871391</code></a>"]:::haskell
    github_release_check["<a href='https://github.com/lambdasistemi/github-release-check/tree/d90131112a4d'>github-release-check</a><br/>Haskell library: check GitHub Releases<br/>API for newer versions of a CLI and<br/>print an update banner. Cache-aware,<br/>opt-out via env var, silent on failure.<br/><a href='https://github.com/lambdasistemi/github-release-check/commit/d90131112a4d'><code>d90131112a4d</code></a>"]:::haskell
    haskell_lockness["<a href='https://github.com/lambdasistemi/haskell-lockness/tree/e53b1be890f8'>haskell-lockness</a><br/>The Lockness chain-reading seam in<br/>Haskell: the typed interface Singular<br/>and cardano-keri consume, the Lockness<br/>data format codec, and one backend per<br/>ledger provider<br/><a href='https://github.com/lambdasistemi/haskell-lockness/commit/e53b1be890f8'><code>e53b1be890f8</code></a>"]:::haskell
    haskell_mts["<a href='https://github.com/lambdasistemi/haskell-mts/tree/ab15f7b2dea7'>haskell-mts</a><br/>Merkle Trees implementation in Haskell<br/>with persistent storage and Merkle<br/>proofs<br/><a href='https://github.com/lambdasistemi/haskell-mts/commit/ab15f7b2dea7'><code>ab15f7b2dea7</code></a>"]:::haskell
    rocksdb_haskell["<a href='https://github.com/lambdasistemi/rocksdb-haskell/tree/a3e86b39f951'>rocksdb-haskell</a><br/>RocksDB Haskell Bindings<br/><a href='https://github.com/lambdasistemi/rocksdb-haskell/commit/a3e86b39f951'><code>a3e86b39f951</code></a>"]:::haskell
    rocksdb_kv_transactions["<a href='https://github.com/lambdasistemi/rocksdb-kv-transactions/tree/e2e77579888e'>rocksdb-kv-transactions</a><br/>RocksDB backend for key-value<br/>transactions<br/><a href='https://github.com/lambdasistemi/rocksdb-kv-transactions/commit/e2e77579888e'><code>e2e77579888e</code></a>"]:::haskell
    singular["<a href='https://github.com/lambdasistemi/singular/tree/6193aa6537b4'>singular</a><br/>A permissionless registry on Cardano for<br/>unique identities and independent<br/>application state.<br/><a href='https://github.com/lambdasistemi/singular/commit/6193aa6537b4'><code>6193aa6537b4</code></a>"]:::haskell
    aiken_codegen["<a href='https://github.com/paolino/aiken-codegen/tree/74f364c10e93'>aiken-codegen</a><br/>Haskell DSL for generating Aiken source<br/>code<br/><a href='https://github.com/paolino/aiken-codegen/commit/74f364c10e93'><code>74f364c10e93</code></a>"]:::haskell
    dev_assets["<a href='https://github.com/paolino/dev-assets/tree/60fcec8ed6ec'>dev-assets</a><br/>Actions for haskell, nix and mkdocs<br/>workflows<br/><a href='https://github.com/paolino/dev-assets/commit/60fcec8ed6ec'><code>60fcec8ed6ec</code></a>"]:::nix
    purescript_overlay["<a href='https://github.com/paolino/purescript-overlay/tree/e1f4cc532a84'>purescript-overlay</a><br/>PureScript core tools in Nix<br/><a href='https://github.com/paolino/purescript-overlay/commit/e1f4cc532a84'><code>e1f4cc532a84</code></a>"]:::haskell
    amaru_treasury["<a href='https://github.com/pragma-org/amaru-treasury/tree/fb1937964196'>amaru-treasury</a><br/>A smart contract for managing Amaru's<br/>treasury<br/><a href='https://github.com/pragma-org/amaru-treasury/commit/fb1937964196'><code>fb1937964196</code></a>"]:::aiken

    cardano_multisig -->|"mkdocs"| dev_assets
    cardano_wallet_tools -->|"singular"| singular
    cardano_wallet_tools -->|"dev-assets"| dev_assets
    cardano_wallet_tools -->|"mkdocs"| dev_assets
    singular -->|"dev-assets-mkdocs"| dev_assets
    singular -->|"dev-assets"| dev_assets
    amaru_treasury_tx -->|"browser-json-tree"| browser_json_tree
    amaru_treasury_tx -->|"cardano-multisig"| cardano_multisig
    amaru_treasury_tx -->|"cardano-wallet-tools"| cardano_wallet_tools
    amaru_treasury_tx -->|"dev-assets"| dev_assets
    amaru_treasury_tx -->|"purescript-overlay"| purescript_overlay
    amaru_treasury_tx -->|"amaru-treasury"| amaru_treasury
    amaru_treasury_tx ==> cardano_ledger_read
    amaru_treasury_tx ==> cardano_ledger_rdf
    amaru_treasury_tx ==> cardano_node_clients
    amaru_treasury_tx ==> cardano_tx_tools
    amaru_treasury_tx ==> chain_follower
    amaru_treasury_tx ==> github_release_check
    amaru_treasury_tx ==> rocksdb_haskell
    amaru_treasury_tx ==> rocksdb_kv_transactions
    cardano_ledger_rdf ==> cardano_tx_tools
    cardano_multisig ==> cardano_ledger_read
    cardano_multisig ==>|"cardano-node-clients"| cardano_node_clients
    cardano_multisig ==> cardano_tx_tools
    cardano_multisig ==> cardano_utxo_csmt
    cardano_multisig ==> chain_follower
    cardano_multisig ==> contra_tracer_contrib
    cardano_multisig ==> github_release_check
    cardano_multisig ==> haskell_mts
    cardano_multisig ==>|"rocksdb-haskell-jprupp"| rocksdb_haskell
    cardano_multisig ==>|"kv-transactions, rocksdb-kv-transactions"| rocksdb_kv_transactions
    cardano_multisig ==> aiken_codegen
    cardano_node_clients ==> cardano_ledger_read
    cardano_node_clients ==> chain_follower
    cardano_node_clients ==> rocksdb_haskell
    cardano_node_clients ==> rocksdb_kv_transactions
    cardano_tx_tools ==> cardano_ledger_read
    cardano_tx_tools ==> cardano_node_clients
    cardano_tx_tools ==> chain_follower
    cardano_tx_tools ==> github_release_check
    cardano_tx_tools ==> rocksdb_haskell
    cardano_tx_tools ==> rocksdb_kv_transactions
    cardano_utxo_csmt ==> cardano_ledger_read
    cardano_utxo_csmt ==> cardano_node_clients
    cardano_utxo_csmt ==> cardano_tx_tools
    cardano_utxo_csmt ==> chain_follower
    cardano_utxo_csmt ==> contra_tracer_contrib
    cardano_utxo_csmt ==> haskell_mts
    cardano_utxo_csmt ==> rocksdb_haskell
    cardano_utxo_csmt ==> rocksdb_kv_transactions
    cardano_utxo_csmt ==> aiken_codegen
    cardano_wallet_tools ==> cardano_ledger_rdf
    cardano_wallet_tools ==> haskell_lockness
    chain_follower ==> rocksdb_haskell
    chain_follower ==> rocksdb_kv_transactions
    haskell_mts ==> aiken_codegen
    haskell_mts ==> rocksdb_haskell
    haskell_mts ==> rocksdb_kv_transactions
    rocksdb_kv_transactions ==> rocksdb_haskell
    cardano_node_clients -.->|"skew 242c5c856f51"| cardano_ledger_read
    cardano_wallet_tools -.->|"skew 330822e16712"| cardano_ledger_rdf
    cardano_multisig -.->|"skew e4b01cb9efdf"| cardano_node_clients
    cardano_tx_tools -.->|"skew ca86f11d27b3"| cardano_node_clients
    cardano_utxo_csmt -.->|"skew 0f44f49c6d7e"| cardano_node_clients
    cardano_ledger_rdf -.->|"skew f5bed571f5c7"| cardano_tx_tools
    cardano_multisig -.->|"skew 631f1341fde6"| cardano_tx_tools
    cardano_utxo_csmt -.->|"skew 56918f33ba74"| cardano_tx_tools
    cardano_node_clients -.->|"skew 371b5930976a"| chain_follower
    cardano_tx_tools -.->|"skew 371b5930976a"| chain_follower
    cardano_multisig -.->|"skew ab15f7b2dea7"| haskell_mts
    cardano_utxo_csmt -.->|"skew 9a5106790759"| haskell_mts
    cardano_utxo_csmt -.->|"skew 85977e8673f1"| rocksdb_haskell

    linkStyle 0,1,2,3,4,5,6,7,8,9,10,11 stroke:#2196F3,stroke-width:2px
    linkStyle 12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58 stroke:#e53935,stroke-width:2px
    linkStyle 59,60,61,62,63,64,65,66,67,68,69,70,71 stroke:#ffb300,stroke-width:1px,stroke-dasharray:4 3
```

**Legend**

| | |
|---|---|
| **Nodes** | |
| ![#5e5086](https://placehold.co/15x15/5e5086/5e5086.png) Purple | Haskell |
| ![#e06c3c](https://placehold.co/15x15/e06c3c/e06c3c.png) Orange | Aiken |
| ![#1d222d](https://placehold.co/15x15/1d222d/1d222d.png) Dark | PureScript |
| ![#7ebae4](https://placehold.co/15x15/7ebae4/7ebae4.png) Blue | Nix |
| **Edges** | |
| ![#2196F3](https://placehold.co/15x15/2196F3/2196F3.png) Blue solid ──> | Flake input (declared in `flake.nix`) |
| ![#90CAF9](https://placehold.co/15x15/90CAF9/90CAF9.png) Light blue dashed --.-> | Flake follows (delegated to another input) |
| ![#e53935](https://placehold.co/15x15/e53935/e53935.png) Red thick ==> | Cabal `source-repository-package` |
| ![#ffb300](https://placehold.co/15x15/ffb300/ffb300.png) Amber dashed --.-> | Pin skew: declarer pins a different rev than the effective (root) pin |
