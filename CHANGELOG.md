# Changelog

All notable changes to `amaru-treasury-tx` are documented here.

## Unreleased

## [0.2.23.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.22.0...v0.2.23.0) (2026-12-24)

### Features

* **tx-build:** write a cardano-wallet-tools bundle with --bundle (#528) ([76b7970](https://github.com/lambdasistemi/amaru-treasury-tx/commit/76b79700a81d8aea4a6cee6e3b6412e7771639b4))

### Bug Fixes

* **tx-build:** refuse a --bundle path that names --out or --report (#528) ([0f9c30d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0f9c30db9a0b31de14bc85319aac7f6b2bb3b687))
* **tx-build:** treat --out - as a file when comparing with --bundle (#528) ([4940f45](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4940f450808bdb3c5290f3c00d02d9ae6fdedd86))
* **tx-build:** refuse a clashing --bundle path before reading the intent ([a14a156](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a14a156f52ca430682641c55035fa1712892ee2b))
* **ci:** ask for the tap token only when the Homebrew tap is updated ([de78795](https://github.com/lambdasistemi/amaru-treasury-tx/commit/de787954f27b324c82986a407f1dd35e20319a98))

## [0.2.22.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.21.2...v0.2.22.0) (2026-10-26)

### Features

* **cli:** --in/--out flags for envelope commands ([55ff184](https://github.com/lambdasistemi/amaru-treasury-tx/commit/55ff184949136f821a197e7c0760c95d3772edd5))
* **vault:** relabel subcommand ([4737f8d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4737f8d0f3c0fc2eeb42136184e345e09f7aaf94))
* **cli:** read UTxOs from the treasury API indexer ([6a7bbc1](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6a7bbc1c172c7ac31deca1ad56f39e2a91b4e479))

### Bug Fixes

* **n2c:** reconnect the provider's node connection when it ends ([936907b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/936907b5f72013896d8bb798ba5b614a303447b9))
* **disburse:** retain native assets in ADA treasury change ([1c61ca7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1c61ca757fd935d2f5a80f2a85ceded8f7440979))
* **intent-json:** swap reward account uses intent network ([e7bf2cd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e7bf2cd797220963a861ad3b3d45fecfba3c6700))
* **vault:** clear terminal echo before the passphrase prompt ([771f84a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/771f84a8e9e162181a48734d6daf634e5852fafe))
* typed errors for byte → hash conversion ([6ac446c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6ac446c83606f042de792b55b6f0b2fadcb03246))
* **disburse:** accept multi-paragraph rationale text ([5ed4275](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5ed427551227807018831e1c6dfc78210469ecec))

## [0.2.21.2](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.21.1...v0.2.21.2) (2026-09-04)

### Bug Fixes

* **api:** bound treasury-inspect against a hung node query ([c6167f3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c6167f372b2b1ed84163d80dfa6d9f8e7a29541f))
* **ci:** avoid permission restoration failures ([d44e47b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d44e47b6199d448780d2545b56bf22a14f9c1c8a))
* **api:** source tip from indexer readiness ([b5d6999](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b5d69993d245495f88c8ff507d5c7d721fee128e))
* **ci:** deploy from the production host instead of over inbound SSH ([1bcef93](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1bcef9325082d400eb8b3bb93fed3c0d0969fdd8))
* **just:** scope format recipes to version-controlled Haskell ([7d24717](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7d24717890fe2a8cd8c58f58d437b90e8cb7292c))
* **api:** bound the build path's provider acquire ([dfbb59f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dfbb59f3d08b11e15b75f55b3d3e483bde44409d))
* **ci:** put the system profile on PATH in the deploy job ([1eeda42](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1eeda428730e964d451a28f723cbda3561123c45))
* **ci:** authenticate to ghcr before the deploy pull ([2c33bc4](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2c33bc456c1e2dc546e8dec54899a647c08fdb12))

## [0.2.21.1](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.21.0...v0.2.21.1) (2026-07-20)

### Bug Fixes

* **rerate:** query deployed mainnet order address ([27713ec](https://github.com/lambdasistemi/amaru-treasury-tx/commit/27713ec3c4cb56ac7a003c1532fd0f94345c67b7))
* **rerate:** conserve cancelled order value ([670dad9](https://github.com/lambdasistemi/amaru-treasury-tx/commit/670dad9a42b5bf319a0a09865df6c7a89d7a111e))

## [0.2.21.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.20.1...v0.2.21.0) (2026-07-18)

### Features

* add book-export overlay emitter ([7b5ef46](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7b5ef461d6de3e7be54392334649408cc9b2fe16))
* add book-export CLI verb ([086f89e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/086f89e6db51512a8563b257da17e24333f63aef))
* vendor canonical journal and generated book ([d3d5e9c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d3d5e9c1e3d0798f10341fb3e197f209ec4727ce))
* add inspector/book pointer to the rendered report ([a2b2700](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a2b2700ba729474b021f125bffc650efc9cad790))
* point co-signers at the inspector from witness, coordinate, book-export ([468dc78](https://github.com/lambdasistemi/amaru-treasury-tx/commit/468dc783775b674c91e04bc953d8eb877c8b9c20))
* **frontend:** link the published book and the inspector in the web UI ([ccd002e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ccd002e67a032398a847fab28469962c080459c1))

### Bug Fixes

* **vendors:** correct Cyber Castellum review_cycle to monthly ([1dee07d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1dee07d0b02b4d69bb7f0fe6737ac3830a6237bf))

## [0.2.20.1](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.20.0...v0.2.20.1) (2026-07-11)

### Bug Fixes

* **auxdata:** chunk long rationale reference URIs ([0a0eddc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0a0eddc183a8394fb859846dcfea372d89132be0))

## [0.2.20.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.19.0...v0.2.20.0) (2026-07-10)

### Features

* **357:** emit unsigned-tx TTL and expose ttl on build responses ([ac4ce7c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ac4ce7c22dbdd936e7c20e3fa447ff19d01ebf8d))
* **357:** group build card into How/What/Analysis with TTL tab ([77f7ecb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/77f7ecb6a99bb646e155e3b845cb06f9a1945679))
* **358:** SPARQL proof suite over the built-tx graph ([197ca93](https://github.com/lambdasistemi/amaru-treasury-tx/commit/197ca9330343c4954adb038bb249e791b2906a9c))
* **358:** render SPARQL proof suite in the Analysis group ([33c1dbb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/33c1dbb524ce6149de6f15cfd7070769c428deda))
* **362:** publish dependency graph in docs, generated by CI ([05dcb90](https://github.com/lambdasistemi/amaru-treasury-tx/commit/05dcb9018635864f718e4e5cd387e2137f274669))
* **365:** stateless POST /v1/tx/introspect endpoint ([32bf9f3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/32bf9f3323018acae9bc2b97e88c21ded86ac23d))
* **365:** stateless POST /v1/verify-witness endpoint ([489f883](https://github.com/lambdasistemi/amaru-treasury-tx/commit/489f8836f27bafa8359f918e57010733f8798c26))
* **api:** add stateless attach endpoint ([8ede609](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8ede609a61b5250f90aa76a24d65bb97643c9585))
* **api:** preflight and submit treasury transactions ([96d3d9a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/96d3d9ab438bc9312c2c07fc4da328d58ff08127))
* **api:** share rate limit for build and submit ([f2629ca](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f2629ca0c843555eb0a49b90bbcb8c1a0a06f7e5))
* **frontend:** add pending transaction IndexedDB store ([90547f6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/90547f61ead7b78b09b3481a0ff3e08481be8e42))
* **frontend:** add pending page route and listing ([6210602](https://github.com/lambdasistemi/amaru-treasury-tx/commit/621060218742e3556ebd2120b60a0464b57cb146))
* **frontend:** verify pending witnesses ([a7b12a3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a7b12a3ca9a367afb91a5007047c8f65c9b79e99))
* **frontend:** submit completed pending transactions ([0453421](https://github.com/lambdasistemi/amaru-treasury-tx/commit/04534215ed402f38e368b76e8fb9d67c5ba4972c))
* **frontend:** rebuild pending transactions ([17972ac](https://github.com/lambdasistemi/amaru-treasury-tx/commit/17972acd7bbc679164d4781f96e37b84de534ada))
* **frontend:** save operate builds to pending ([1635dfb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1635dfbc8783ca76d4e4b9cb46ade01a30855fbc))
* **frontend:** copy unsigned tx from pending for distribution ([168dd40](https://github.com/lambdasistemi/amaru-treasury-tx/commit/168dd40135e859e954f72ae16618a4e9f9c314de))
* **frontend:** persist resolved graph-effect for pending inspection ([bdbe64d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bdbe64dac7d0fbef3a531216cf3d081f4bedce39))
* **frontend:** rebuild backfills graph-effect for inspection ([13dac06](https://github.com/lambdasistemi/amaru-treasury-tx/commit/13dac0601b08e806af7fedbb36f8844af735bcc0))
* add pure swap re-rate body builder (#406) ([9108891](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9108891124c3d27ddec0e949c4205481b4576bfb))
* **cli:** swap re-rate command (+ PlutusV2 order-script fix) (#408) ([4122264](https://github.com/lambdasistemi/amaru-treasury-tx/commit/41222649ad081eca35a4ae79bd648f109836dae3))
* **api:** POST /v1/build/swap-rerate (#414) ([1ea0392](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1ea039281e9b151679c0bad767b026f8e8743228))
* **frontend:** re-rate as another swap operation in the Operate UI (#416) ([7758f8a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7758f8a55d6862315768eda395fdae7a4b15924a))
* **devnet:** treasury-swap-full-e2e — deployed treasury + swapProgram debit (#413) (#417) ([75e1ff6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/75e1ff66128d663eb85fc79d7d732beb3c05130c))
* **pending:** make queue self-contained ([f7f6960](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f7f696053c5049989a5d913fb28cd3b5e8de0d7c))
* **devnet:** support multi-owner registry rosters ([6f3bf82](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6f3bf821665d7ed5dcb4903307f80248411c9cfb))
* **devnet:** use multi-owner swap roster ([1e5759d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1e5759db726e1e5747f7ff090406d3892ba7fa6d))
* add coordinator v1 client types ([80e8626](https://github.com/lambdasistemi/amaru-treasury-tx/commit/80e8626e3c663b87b8b0504ef6d232276ca29377))
* coordinate witness collection workflow ([27a9b5e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/27a9b5eb277258e6cf91e776fb6fda3f81056ec0))
* expose coordinator client cli ([bf0ae27](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bf0ae27896fc8d436d07bbe580c8125423ded17a))

### Bug Fixes

* **frontend:** fold /operate Reset into the progress nav ([a6c7fc6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a6c7fc616005401e55a75090d99ac2dc5a8f5053))
* **362:** commit-invariant graph + git diff in drift gate ([7eaee58](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7eaee588083888c88e2e3ebc96da3c6843464845))
* **api:** serve pending SPA deep links ([681e392](https://github.com/lambdasistemi/amaru-treasury-tx/commit/681e3924867e96abf9891de4f05d69babd2c16c9))
* **frontend:** rebalance pending cards + middle-ellipsis detail values ([89f5429](https://github.com/lambdasistemi/amaru-treasury-tx/commit/89f54293452f1e2a846af9f2fa7fa0cf484bc0c7))
* **frontend:** short-hex remaining pending hash sites ([bf9cac6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bf9cac6537b487f3a5195d5cf821fca05e7bfd86))
* re-rate funding uses wallet address selection (#420) ([0afedb2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0afedb2f874c0d44561103b07574e0890c657c56))
* carry PlutusV2 cost model in devnet (#422) ([26f0afd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/26f0afd0dbe935aed7bfa2c58e682cf752054610))
* **routing:** carry dashboard route in query string ([b64f3ca](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b64f3ca2827290ecd00ccc507da92a7c533e2285))
* align coordinator fee-status client ([bc9588b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bc9588b84b875a93b87ab76c1ba6f1850f574f1c))
* **devnet:** make treasury-swap-via-coordinator smoke deterministic ([abd2541](https://github.com/lambdasistemi/amaru-treasury-tx/commit/abd2541cb4723783a7268f7238167e381fbdcadf))
* **api:** timeout the single-flight build/submit limiter, add debug tracing (#449) (#450) ([d3279fe](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d3279fefe35be1fbdb237d30b6d0b98e833c3128))
* avoid double provider tracing through indexerProvider (#463) ([21bc532](https://github.com/lambdasistemi/amaru-treasury-tx/commit/21bc53225ae0d2cb7e4dbf104a032828ce9c4467))

## [0.2.19.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.18.0...v0.2.19.0) (2026-06-10)

### Features

* **frontend:** reactive debounced tx build on /operate ([216f16b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/216f16b842236635cf18a07f3c778801803cdc71))
* **frontend:** /operate actions row at top, drop result jump ([8eef539](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8eef539bec61e6f837ae5ec27a6c7ed5f19ed5a0))

## [0.2.18.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.17.0...v0.2.18.0) (2026-06-10)

### Features

* **disburse:** ADA intent and tx build carry N beneficiary outputs ([58b0260](https://github.com/lambdasistemi/amaru-treasury-tx/commit/58b0260a6bb6131bcb00a6cf2785c63ab137702f))
* **cli:** contingency-disburse-wizard accepts multiple destinations ([5154cd7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5154cd784e4255cd472ca55de89ef777807ab1e9))
* **wizard:** pure buildContingencyDisburseIntent for N destinations ([1282337](https://github.com/lambdasistemi/amaru-treasury-tx/commit/12823375bf0b13ff295d64da020177847d7832f3))
* **api:** /v1/build/contingency-disburse endpoint ([7843144](https://github.com/lambdasistemi/amaru-treasury-tx/commit/78431441653643e345a10f5dbc567d692b7c7621))
* **frontend:** Operate Contingency Disburse mode with destination rows ([881bcdf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/881bcdf0809dd8324ba414d2e14479a6378367ac))
* **cli:** thread rationale references through contingency disburse ([6a5b49b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6a5b49b55a5926169a1a2c7ad7496c3dee3ca505))
* **frontend:** shared Format module — readable ADA amounts + truncated hashes ([97c9c72](https://github.com/lambdasistemi/amaru-treasury-tx/commit/97c9c72efb2e24724a8c67e57d0e273121fd6938))
* **frontend:** P2 consistency, mobile layout, contingency all-signers UI ([23fe79c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/23fe79c2724180c6848c2f1ab67b70274ed9366a))
* **frontend:** align operate destination and reference cards ([051e9b5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/051e9b5c7d13a982837209a526424379ae441459))
* **disburse:** contingency disburse carries CIP-1694 references (IPFS) ([0952f30](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0952f30e91b95f29ec87a086ffb7717003ed7cb7))
* **history:** metadata address→entity triples + address-resolution query ([4c0d004](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4c0d004cc8f89e9636f573827c487796e0269d03))
* **api:** resolve tx-detail output {scope,role} + structured values ([f8f2e90](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f8f2e9099243becd6a5332c5ad0a36ac4d7d4d3c))
* **inspect:** project treasury spend redeemer via embedded CIP-57 blueprint ([3d2dddf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3d2dddf6f645476dcdbf9ce9ed236eb3167a77e6))
* **inspect:** project swap order datums via embedded CIP-57 blueprint ([c6e16cb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c6e16cb84d908fa864c6e764adfda21af8710e11))
* **frontend:** SPARQL lenses + resolved/projected tx-detail rendering ([de3a9e1](https://github.com/lambdasistemi/amaru-treasury-tx/commit/de3a9e10a665ea95cf6ebd41574e5b4806ba559b))
* **frontend:** readable audit transaction detail ([0367ac6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0367ac6935fe2575e8a36e1f035be99fd2f48dd5))
* **history:** emit metadata entities in cardano-ledger-rdf vocab, joined to the body graph ([59410e2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/59410e22e8f1747db2cd96ef8710d433062db003))
* **history:** SHACL shapes validate the unified cardano-ledger-rdf graph ([4381685](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4381685285e411034ab6da30405af451e48d590d))
* **api:** resolve tx-detail inputs via UTxO outref lookup ([002b312](https://github.com/lambdasistemi/amaru-treasury-tx/commit/002b312fc48adad699e464df67c876697226a859))
* **api:** emit resolved graph-effect for the unsigned tx build ([d826ef1](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d826ef173e9e0762e5ce9a345f05e3dc9d33c4c0))
* **frontend:** Operate Graph tab — resolved spend→produce effect preview ([730a14b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/730a14b78f97f478f6c93d5eb4db7309f34ea103))

### Bug Fixes

* **disburse:** take multi-destination fee from wallet change, not a scope ([638ad29](https://github.com/lambdasistemi/amaru-treasury-tx/commit/638ad29efa9d3e4cb98cf1a7838f5b8a4552c1dc))
* **auxdata:** chunk rationale description/justification to 64-byte cap ([2ce998a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2ce998af90896de7952d3630cb5751573dc6ebae))
* **report:** classify disburse destination outputs as beneficiary ([100e8e6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/100e8e6e421eaf141cddf55ec074a4a251e020aa))
* **api:** use server-configured metadata, drop client-supplied metadataPath ([6965d1f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6965d1f8dcf489924ef0744a06b80694e6576694))

## [0.2.17.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.16.0...v0.2.17.0) (2026-05-31)

### Features

* **269:** /operate field highlight from server FailureTag.field  (T027 remainder) ([2130e25](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2130e25270a555d38b784594ed54da08992bd7cd))
* **277:** Wizard.Disburse.buildDisburseTx (extend #269 to disburse) ([6aae85b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6aae85b5d1ed8bbda0d4cd13f60fb8a56e0b3ede))
* **277:** Wizard.Disburse.buildDisburseIntent — typed-Either intent assembly ([2a46fae](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2a46fae5e65d4a2904aed1eeec11eaa0d74a9b39))
* **277:** POST /v1/build/disburse — HTTP wrapper around buildDisburseIntent + buildDisburseTx ([6ec0c61](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6ec0c61be1f66ef00e20d64cabe80a6809053405))
* **277:** /operate disburse mode — segmented Swap/Disburse toggle + dual encoder/decoder ([4badd7a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4badd7ae01846ef43b8fc527b6e80a5f1b3f8c0f))
* drop dev-host brand + add disburse rationale references form ([90ef94e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/90ef94e9d2540589b2373850c9d4d0d5b5f96dc1))
* **280:** Wizard.Reorganize.buildReorganizeTx (extend #269 to reorganize) ([d946cd0](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d946cd0646f2b6393b5ce2e53e21802cc5cfc18d))
* **280:** Wizard.Reorganize.buildReorganizeIntent — typed-Either intent assembly ([66c3abd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/66c3abdaf1707fc42c3508f834969b9565a49365))
* **280:** POST /v1/build/reorganize — HTTP wrapper around buildReorganizeIntent + buildReorganizeTx ([5e311e9](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5e311e97773413657c922916d2fe5b11d5565fce))
* **280:** /operate reorganize mode — three-way Swap|Disburse|Reorganize toggle ([06ea0fd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/06ea0fd0b478ecba825b8fc41b86e26705f74d48))
* **267:** Shell.Book — typed named/free-text per-field history persisted in localStorage ([df37871](https://github.com/lambdasistemi/amaru-treasury-tx/commit/df378716e6baa9bf7f0d2a25a1df7a918efe6b3f))
* **267:** /operate wires Shell.Book — named-book widget + free-text datalist + record on ClickBuild ([7ce58c3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7ce58c3d15d85222ddc03114a492ce808cb3ba7f))
* **267:** /books route + named & free-text card UIs (rename, add, remove, clear) ([620e467](https://github.com/lambdasistemi/amaru-treasury-tx/commit/620e46747d6888af4d76ec6ce656168eae68f91c))
* **267:** /books import/export — bundle + per-book, file + clipboard transports ([1ddb76e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1ddb76e1d282528e48dc078ccebb8cbda8fa2463))
* **267:** /books row polish — icon trash (guarded), copy, clickable typed values ([7e5681e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7e5681e200a2c9cb8d3fb9fcb3a9ccdbc4e5b004))
* **267:** /books — group cards by semantics (Identities, References, Rationale, Build parameters) ([8486d19](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8486d19641e3cf68a7498b0f882e8318d3d3c552))
* **267:** collapse references into one compound named book ([13600a3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/13600a388f796ff8beb75b38343fc0df8295f271))
* **288:** Shell.Book — operate_drafts + operate_history + auto-save helpers + per-book cap ([4234232](https://github.com/lambdasistemi/amaru-treasury-tx/commit/423423234406022721e0ae550d621060f3bec503))
* **288:** /operate auto-save + Drafts picker + Save as draft + History picker + on-build history append ([d8a9162](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d8a91628923071f5cfd2def070190bd27edd9bbf))
* **288:** /books Drafts group + History card + bundle import/export for operate_drafts and operate_history ([1c042a7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1c042a78eda0571b55899bc848362981af688131))
* **config:** add treasury profile resolver ([30b796c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/30b796c432f0d085644139e22b147ef05f007b1a))
* **cli:** resolve treasury-inspect config profiles ([18e055b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/18e055badb8ab550884593ceae651b8c0280d969))
* **api:** resolve dashboard config profiles ([738a921](https://github.com/lambdasistemi/amaru-treasury-tx/commit/738a92151a2b8923cd795b271bcaedc9a7e90ec9))
* **242:** Amaru.Treasury.Api.Indexer runner + readiness gate ([31ce5d8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/31ce5d896f9c7000580e8980ca4e17b313feb5d6))
* **242:** API container reads from in-process indexer; remove IORef cache ([fac4b47](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fac4b4790af3cb5f4c387f9800472d63b49215c5))
* **242:** plumb treasury interest set into the embedded indexer ([2fb30b6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2fb30b6d113ff896abb0cd7136c64f20add200d6))
* **242:** persistent RocksDB volume for the embedded indexer ([61f7f29](https://github.com/lambdasistemi/amaru-treasury-tx/commit/61f7f29b1e5ab179d48b5c02e7eef0d0dddd737a))
* **242:** devnet smoke proves zero-GetUTxOByAddress on the request path ([e39b83f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e39b83f9aba5d782c22174375715a78b58569543))
* **289:** mobile topbar + Playwright responsive smoke harness ([8014550](https://github.com/lambdasistemi/amaru-treasury-tx/commit/80145504e83dbdf74210e0fba38a716baf2de94c))
* **289:** /operate action bar — non-occluding on mobile ([a5b1ec8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a5b1ec8a32dfb5b8ff839177f4a356c5a8537948))
* **289:** /operate a11y — labels, aria-invalid, aria-describedby, touch targets ([063fa57](https://github.com/lambdasistemi/amaru-treasury-tx/commit/063fa5784d438b88884a40fc39a2e775bc465dd2))
* **289:** /operate sectioned progress + first-blocker navigation ([9fe8a32](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9fe8a328ac0e437de91a30d18eb8acf9cea237cc))
* **289:** / dashboard status row — chain tip + refresh time + per-scope state ([2ed8d79](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2ed8d798fb937acdc65a8562684a3a781e2ea889))
* **289:** / dashboard copy actions colocated + immediate feedback ([fe6c8ed](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fe6c8edb213b5641f4bb52becf881e5cece13145))
* **289:** /books empty-state — group collapse + disabled empty actions ([3a88470](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3a88470f7d776a8c36a22823a8c820366112de20))
* **289:** theme palette refinement + reduced hero scale ([deebd96](https://github.com/lambdasistemi/amaru-treasury-tx/commit/deebd96f355a61e4ed969bda6844c70752743e3e))
* **284:** constitution Principle IX + remove stale App.js ([1848d18](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1848d188a440b0976ff80469f695c1aea1872245))
* **299:** md-icon migration + a11y theme toggle ([e7e763f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e7e763fcf620cc5c51f6e693fa6d0998fba4710b))
* **299:** mobile topbar reorder + copy-row grid + ui-review record ([54e650b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/54e650b9c30e92c300fa14a646434f8addba9d8f))
* **api:** switch indexer interest set to IndexAll ([a50259b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a50259bfa556dd902bbd32e17ca73bbe5cba1105))
* **api:** consume typed indexer runner ([c578126](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c578126aa3e7c17457551bbd93f272c67d53f22d))
* **history:** decode treasury transaction roles ([0a8ebf4](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0a8ebf4beb6352fbebc28d7da26788bccef5ad09))
* **history:** add scope history command ([3be4d43](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3be4d4396422a2865637c470467beb56f68ececb))
* **api:** expose indexed scope history over HTTP ([1d026dc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1d026dcfea4cb5a1b62a2a65153afaa85f19228c))
* **history:** add transaction detail lookup ([8817169](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8817169e583d3e20bdcdc78a53bcd0a9b6fba2b5))
* **history:** index inbound treasury funding ([f2e4d2f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f2e4d2f646889083b13b51ab2155cfde50cbca74))
* **indexer:** store raw tx CBOR in history payload ([d7c1af8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d7c1af8a76ff368efb4337d849fb9ffd3cd4634e))
* **history:** named SPARQL/SHACL layer over indexed history ([65ae7e3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/65ae7e3017baa652d9f91c27b0e809aef9f5d73b))
* **cli:** filter history by role, asset, slot-range and direction ([516c29c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/516c29c5d3c615a5cc579a506daedc29a28c3790))
* **api:** history filter params and rdf-query/shacl endpoints ([4085b76](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4085b764646dcdcb27e3a247dac1c63fabb25113))
* **310:** add webui tx audit view ([788231b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/788231be07cc965445b846a3e745ed05391918f4))
* **api:** expose indexed tx detail endpoint ([322c624](https://github.com/lambdasistemi/amaru-treasury-tx/commit/322c624e45f985cedb159c975480266cf7001d75))
* **frontend:** wire tx audit detail endpoint ([3eb5ea2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3eb5ea2e8de37d8a6c3ea27b42f52a9f81886bc6))
* **api:** add indexer-backed state read endpoints ([e0f4beb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e0f4bebe7c96d0e6c3465fae7b027b0df6ac3578))
* **api:** add node utility and health endpoints ([05a1787](https://github.com/lambdasistemi/amaru-treasury-tx/commit/05a17870adc841c10088e0be03ecb784dc793bfe))
* **cli:** add serve config command ([df2cc2b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/df2cc2bf495f021fdd2fdadc1c992805bb78763b))

### Bug Fixes

* **280:** reorganize mode — drop the 'add a co-signer' constraint ([49fe94a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/49fe94a1014bb37c849f318bbc0d826d3715e9f0))
* preserve mixed treasury native assets ([88723d9](https://github.com/lambdasistemi/amaru-treasury-tx/commit/88723d97310a439a8b11fab24071ff2961a61eee))
* **242:** mainnet Byron EpochSlots = 21_600 (was 86_400) ([b18e8fd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b18e8fdefd0a55f25f9b027a2e0ef5d1989ce82b))
* **289:** drop unused spago `test` block — unblocks nix build .#frontend offline ([3b9aaab](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3b9aaabbdaa9de0e55377f5f5c2f64de0f32150b))
* **cabal:** add missing swap-probe Mary dependency ([25db34f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/25db34f1f87080fbb3913fe5351936c9bb1b70a9))
* **260:** inspect JSON viewer — hairline row separator per key/value pair ([f0a09bb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f0a09bba984ad1c14eb8a35b6e2fbad52fa9ea2e))
* **182:** pre-flight `witness --out` parent dir before passphrase prompt ([c8f418e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c8f418e3af5ea1c45ac6fe70e8b0358f97fe0cc1))
* **233:** reorganize-wizard --exclude-utxo applies to treasury too ([b1812ba](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b1812baac1c1a46c5c1b7df31b70b16ed7595344))
* **179:** swap-wizard refuses single-signer rosters ([dff7aca](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dff7aca99140763cf7444776e1c6473a3a196dd9))
* **api:** project configured chain-sync start point ([44a5ad6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/44a5ad64bed095034874de3246cbf65f44786720))
* **api:** use indexer-backed provider for build UTxOs ([0cc613e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0cc613eb21d484bf7ff9eb94c9d1d29391e7518d))
* **api:** keep POST builds off reference UTxOs ([0dddd53](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0dddd531f728deb0495f84cf6700e433b5887db8))
* **history:** decouple list filters from RDF ([180b075](https://github.com/lambdasistemi/amaru-treasury-tx/commit/180b0758cb55b73bf43c08e37907953146c3ec01))
* **history:** skip RDF body emitter failures ([2d9593a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2d9593abadf13916205361478c9441d46761734d))
* **image:** create writable /tmp for history RDF pipeline ([27c8a70](https://github.com/lambdasistemi/amaru-treasury-tx/commit/27c8a70588701068b700cba023f26ad81ce055a2))
* **compose:** mount tmpfs /tmp for the history RDF pipeline ([c3457dc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c3457dc5f521a479b7bbcd77e8abd0ce0e2dc2a3))
* **api:** add /audit to SPA fallback routes ([04f94d6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/04f94d6c897cda75ddf5d2664f159b8a7eead7da))
* **indexer:** keep redeemer inbound payments ([a0c3730](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a0c3730f8ac3a07b9efd8592259ac907d61d29fa))

## [0.2.16.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.15.0...v0.2.16.0) (2026-05-24)

### Features

* **269:** Wizard.Event.BuildEvent + renderBuildEvent (T003) ([fb7930a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fb7930a44fb0feffec758979c0c82a8bec8dfa29))
* **269:** sysexitsForBuild :: BuildFailure -> Int (T005) ([638694a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/638694a9b785d6b8af96c8a252ecf8f877cd3c84))
* **269:** buildSwapTx + projectBuildError + per-variant harness  (T006 + T008) ([18b8eb1](https://github.com/lambdasistemi/amaru-treasury-tx/commit/18b8eb1683fb4ac264cecbbba8b128170836182f))
* **269:** extend SwapBuildResponse + wire runBuildSwap to buildSwapTx  (US3 backend — T020 + T021 + T022 + T023) ([dba953e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dba953e58c2af859f2c858390aa2f2c581c2fb1d))
* **269:** /operate populates CBOR + Report tabs from response  (US3 frontend — T024 + T025 + T026 partial) ([c5b92f7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c5b92f76195dac3c3ab3bbfa95fee7bdf3604b94))
* **269:** /operate status banner surfaces typed failure  (US3 — T026) ([7f42a07](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7f42a071fb58d1cf4bf80f8cb44c56f34f3f61e4))
* **269:** /operate form-level validation — wallet bech32 + co-signers  (US3 — T027 UX) ([ec39c87](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ec39c877381fb14a8beabb340d208e5c61bd70cd))
* **269:** CBOR tab serves both bare hex + cardano-cli envelope; gate polish ([8064c60](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8064c6017fcc9a98c88a132324f73ad9c9e23f02))

### Bug Fixes

* **269:** docker image — ship every frontend asset, not a fixed list ([eb9caff](https://github.com/lambdasistemi/amaru-treasury-tx/commit/eb9caff7e799d6765d8549cbc555c9e07bd977c7))
* **269:** JsonTree styling — dark mode + .v-copy--block chip ([bab912c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bab912c12c32a71090a1309037b5a86ff09afaf9))

## [0.2.15.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.14.0...v0.2.15.0) (2026-05-24)

### Features

* **239:** derive recent-txs manifest at build time ([8611bff](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8611bff509b21a8e910a6618349b146abfb7c819))
* **239:** bake build identity into the image ([c10a4d2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c10a4d24ebbd0b80d2b3bfebe7e98ca4c135a3ff))
* **239:** servant api surface + halogen frontend scaffold ([8279ab1](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8279ab13849b8460d5b249716ea6a1888bc0b5a5))
* **239:** servant Handlers + mkApplication wired through wai ([ae08f77](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ae08f777c75c182b2c0d0a49c875a5f9185d8e8c))
* **239:** http binary + docker image + production compose recipe ([95c812f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/95c812fb38350ac3108a3e86a5abe07b7712be4e))
* **239:** halogen dashboard fetches + renders all four scope JSONs ([b0ad2b7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b0ad2b77d059ff6f4479789f0b835c268c5bb6c5))
* **239:** typed JsonView with txid/policy/address resolution + lambdasistemi CSS ([3f3d87e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3f3d87eda8f534214818e37ea80bc4a763fabb5d))
* **239:** 30 s auto-refresh tick (FR-012) ([06b3005](https://github.com/lambdasistemi/amaru-treasury-tx/commit/06b300573adf67fdf395df0dcf1ab96106b0cb85))
* **239:** polish dashboard — status banner, summary stat cards, request timeout ([5ac9e6e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5ac9e6ec35168350fc217cfbf5d61db60ad4ffea))
* **239:** Material Web Components UI + server-side cache + dev variant ([0c1d7e6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0c1d7e6121db8cc045bb912db200236b04ea6af7))
* **scripts:** build-may-antithesis-disburse.sh ([857efa0](https://github.com/lambdasistemi/amaru-treasury-tx/commit/857efa0bd69907e456a099e7031497a33ddf0874))
* **transactions:** submit may Antithesis 400 000 USDM disburse + archive ([bdee6fa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bdee6fa45feb903fb525ab4e09bd3f4716ff98b0))
* **259:** typed WizardFailure / BuildFailure / FieldId ([c8d7d5a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c8d7d5a0dff83aa1e9c116eda469bca0dc675f12))
* **259:** Wizard.Event re-export shim for typed tracer events ([9b396b8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9b396b8ed31dd42d5f933758ef11021fc0c59883))
* **259:** pure-Either tryResolveSwap/RateParameters helpers + buildSwapIntent stub ([b9dd6d2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b9dd6d2ee1c5a4e30a8a95f00813b5bb9261216a))
* **259:** buildSwapIntent body — 240-line port with typed failures ([b6d5b00](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b6d5b00e9baa1af02b9a3675b2ae68321b575d0b))
* **259:** rewire runWizard through buildSwapIntent + sysexits exit codes ([cd7eddd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/cd7eddd34d3f7da2bbc335de0f9ce90ada023357))
* **263:** POST /v1/build/swap — HTTP wrapper around buildSwapIntent ([af781b4](https://github.com/lambdasistemi/amaru-treasury-tx/commit/af781b4889de448ae2c0017334a814198bee647b))
* **263:** SPA fallback so direct loads of /build serve index.html ([da71458](https://github.com/lambdasistemi/amaru-treasury-tx/commit/da71458bb23914d9420219904d8da9b97a88cb8e))
* **263:** /build page — minimal form + POST loop ([49bd78a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/49bd78a3d96e543be9f2808c6f3605d8cb32cedd))
* **263:** catch uncaught exceptions in runBuildSwap (#265 follow-up) ([bfe48df](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bfe48df6511505d598e97036404a77e0ae3319b0))
* **263:** rename Build→Operate, share chrome via Shell, adopt real design CSS ([3f6c9ad](https://github.com/lambdasistemi/amaru-treasury-tx/commit/3f6c9adb211b4950abe8d56bcfa8c08d1152f2d7))
* **263:** JsonView tree — CAD brackets, recursive dblclick, copy buttons ([dcaf6b5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dcaf6b534dabe57fc3d457a3674b7aaae7212006))
* **263:** structure-level copy + hanging-indent wrapped values ([f4d58e3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f4d58e39dc78aa5081f11d60238bdf547dc9059d))

### Bug Fixes

* **239:** bind /node/mainnet (not /node/mainnet/ipc) — production cardano-node creates the socket at /node/mainnet/node.socket ([09f592b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/09f592b387a67316e67974c1505c2290dc9ab527))
* **transactions:** correctly-redacted Antithesis invoice CID ([1dfbe26](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1dfbe26cfc9137aba45aa007dcc37b0bf247f95f))
* **239:** drop redundant cardanoscan row + add missing Contingency scope card ([59a5db7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/59a5db7c461263f4393b029992122da7ca9b4a57))
* **263:** JsonView txin links + dedupe link underline ([a144a53](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a144a53bdd82fcb87c21220bdc239d7d04514340))

## [0.2.14.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.12.0...v0.2.14.0) (2026-05-22)

### Features

* **intent:** real ReorganizeInputs + ReorganizeIntent shapes ([f836a6c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f836a6ca5524e57b3388114d02b758443029c864))
* **tx:** add Build.Reorganize runner + materialization golden ([15ec7e7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/15ec7e7d889c638c2c58d48c91d2aa7e1368227b))
* **tx:** wire SReorganize dispatcher arm ([2ac9b7f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2ac9b7f16444b5e555e4aea076f1e8217c26c09b))
* **cli:** reorganize-wizard parser + stub runner ([6c155fa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6c155fadb1703d9364ebb1395b936c90d3ab6bb3))
* **cli:** wire reorganize-wizard subcommand into dispatcher ([05675a6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/05675a635207f5b0d4c58c18e325f2d9867a8134))
* **tx:** reorganize-wizard resolver + pure translator ([fd4857d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fd4857d5461b0f852270d2554629f25fabfec54a))
* **cli:** wire reorganize-wizard live runner ([bd38c8a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bd38c8a2d2e9e6097e22dde543c271704909262b))
* **smoke:** reorganize phase scaffold + MISSING_REORGANIZE_BUILDER guard ([18973aa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/18973aa58ec8d0165226ae39f928469d81a27f99))
* **smoke:** live reorganize phase + asset preservation assertion ([a2c73c8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a2c73c8186f708a426f59c99c6784db394049726))
* **smoke:** assert reorganize exec units within pparams.maxTxExecutionUnits ([78dd9f9](https://github.com/lambdasistemi/amaru-treasury-tx/commit/78dd9f977426d148e2f774ff2e141bdcb2e6abf3))
* **transactions:** may 2026 network_compliance disburse-reference manifest (v2 schema) ([d65f03b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d65f03b98368e376b0399bcd71bd2c887c1fbb1d))
* **auxdata:** add RationaleBody.rbReferences with d6c14625 golden ([7dfc511](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7dfc51114b0e5de46e8d0ddc6ca7e2ab898e3463))
* **intent-json:** allow references on disburse rationale (schema + round-trip) ([96c1e57](https://github.com/lambdasistemi/amaru-treasury-tx/commit/96c1e575309802b79282806cc2202efbbd8d98bb))
* **disburse-wizard:** add repeatable --reference-uri/-type/-label flags ([5b16994](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5b169946a98d5cb08a8b6f706f562f9e2f59f9fa))
* **reorganize-wizard:** admit any resolved network (mainnet, preprod, preview, devnet) ([f33ad97](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f33ad972410a36e411ac80e6175b63209bb9fa7b))
* **wizard:** shared InputControl module for --exclude-utxo / --extra-tx-in (#184) ([6c62b0f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6c62b0fb9e5c0c498116138b995cfc67b5a965f9))
* **swap-wizard:** --exclude-utxo / --extra-tx-in (#184) ([5ae22ba](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5ae22ba39ef7610c7c3bb10032dd79f343ebb00f))
* **disburse-wizard:** --exclude-utxo / --extra-tx-in for disburse + contingency-disburse (#184) ([6b1b45c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6b1b45cb3e7c1109844f2e4c0e3815d668def196))
* **withdraw-wizard:** --exclude-utxo / --extra-tx-in (#184) ([a9a17fe](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a9a17fe0bc489f80385af51876c546f9974d6b70))
* **registry-init-wizard:** --exclude-utxo / --extra-tx-in (#184) ([df8e949](https://github.com/lambdasistemi/amaru-treasury-tx/commit/df8e94991bc3344d7db2fc4ad5874441b7a4edb3))
* **stake-reward-init-wizard:** --exclude-utxo / --extra-tx-in (#184) ([5cae06d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5cae06d9a75d76eb18a753ff01ae5ca94dd39d12))
* **governance-withdrawal-init-wizard:** --exclude-utxo / --extra-tx-in (#184) ([c2e745c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c2e745cd00763d8095e0de883a66972f28bfef99))
* **reorganize-wizard:** --exclude-utxo / --extra-tx-in (#184) ([66f4b77](https://github.com/lambdasistemi/amaru-treasury-tx/commit/66f4b77904f5a277cb377127ae1881f05b00cc09))
* **reorganize:** projected linear descent picks largest fitting batch ([adb8863](https://github.com/lambdasistemi/amaru-treasury-tx/commit/adb8863d0e4d223d5a6aa6cc6ac8785e95176fe3))
* **reorganize-wizard:** --funding-seed-txin optional; fall back to wallet auto-pick ([80e6032](https://github.com/lambdasistemi/amaru-treasury-tx/commit/80e6032e43de571b14a40e833e7f093ce435aaca))
* **scripts:** operator helper to materialise may CC disburse-wizard argv from #201 manifest ([a92b480](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a92b480731fc501bdb15a4b510679c824bb444ee))
* **scripts:** build-may-cc-disburse.sh rundir layout + rationale text fields ([96bbf87](https://github.com/lambdasistemi/amaru-treasury-tx/commit/96bbf8779ceac0e47260b5066927e85422c7bbcf))
* **transactions:** build may CC 18 750 USDM disburse (unsigned tx + summary) ([0367c4b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0367c4b80a2ecf84ffe89d9185e43ffd7fc755cb))
* **transactions:** attach owner witnesses to may CC disburse ([0f5f358](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0f5f358b5b2d4ba073cdd74a55aae12405e80294))
* **transactions:** submit may CC 18 750 USDM disburse + archive ([6151404](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6151404b1ed543664c3e1ec95f145fcf48391274))
* **transactions:** submit and archive reorganize batch-01 (network_compliance USDM consolidation) ([b566259](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b56625940642759cdcd02d57123818ae9b535afa))
* **transactions:** submit and archive reorganize batch-02 ([603c62a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/603c62ad4efccde7c6c099c304391eb0a1ddc194))
* **transactions:** submit and archive reorganize batch-03 ([90abee7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/90abee7d344f2fcb00f56920768aa65c97fe9bf6))
* **transactions:** submit and archive reorganize batch-04 ([0287cea](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0287cea973f37628094a85d720016392ea565360))
* **transactions:** submit and archive reorganize batch-05 (final consolidation) ([5b3e0ee](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5b3e0eeb2770b3431ab9e893673988b2cc16d267))

### Bug Fixes

* **build:** repair withdraw Phase-1 construction (#191) ([1c5c23c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1c5c23c0c4571522cb116300a920543f7e1fa3e1))
* **build:** repair governance withdrawal Phase-1 construction (#191) ([5385535](https://github.com/lambdasistemi/amaru-treasury-tx/commit/538553580df943ef09f4cdfa6ecf722428acdc14))
* **build:** account withdrawal rewards as transaction supply (#191) ([f6d2532](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f6d253258ce36ee2de9d0e9e332aba6e5a3b0d65))
* **build:** validate withdrawal-bearing final transactions (#191) ([4a2fee6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4a2fee66be87ac371409dfdf0327e9f22df9c409))
* **smoke:** key reorganize treasury-utxo count on treasuryUtxos ([2e5f2c6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2e5f2c6d5d19554429940ee52b710b452a90b353))
* **rebase:** default reorganize rationale references ([fad9efc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fad9efc80e14f6c9f73479af239f13fd086ec4b1))
* **reorganize:** include scopes-NFT reference UTxO so phase-2 succeeds ([ea43342](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ea43342b26e2dcf21f24aaabd66dff58f8a41984))
* **disburse-wizard:** USDM leftover keeps full treasury input lovelace ([201dd8f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/201dd8f09078c46a5893e04cd1cfdbe644b44b2a))
* **reorganize-wizard:** drop script-deploy UTxOs from treasury-fund selection ([d9c7888](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d9c7888372ee7d91de67d8ec2e22513adfdb9c8a))
* **treasury-inspect:** apply the same script-deploy filter as the wizard ([339073a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/339073ae8be35c83f61bb1ca41210fb49c1f099b))
* **disburse:** observe USDM min-UTxO compensation ([47c6c1a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/47c6c1a2211ba8aa911faa7c4fe3a32caf4e4c61))
* **reorganize-wizard:** default description ≤64 bytes for Conway metadatum cap ([c9a6944](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c9a6944969d2f097382233ffe3f52fb7977bb17c))
* **vendors:** resolve crypto_accounting_group onchain_address ([d15d53c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d15d53cf3902b20419758d9e42decc59dfdc15ac))
* **transactions:** regenerate may CC tx envelope via envelope-tx (canonical "Ledger Cddl Format") ([bf7a33f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bf7a33f6e552079b5c9a6347e6a2c8fc38dae771))
* **transactions:** rerun may CC unsigned build (new validity slot + txId) ([7b75c9b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7b75c9b473ca5907955ba34a7a59793cb989f51b))
* **transactions:** rerun may CC build on #229 base (treasury pays min-UTxO via redeemer) ([bcee355](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bcee355d3c8f3f8bc3f72de6cbd0a8055f0e6dd6))

## [0.2.12.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.11.0...v0.2.12.0) (2026-05-21)

### Features

* **intent:** add seven init sub-action variants (#157) ([1da56b5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1da56b5b420a2513d42b13deee2a31e10ad0fe75))
* **build:** dispatch registry-init sub-action intents (#157) ([1f7bf03](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1f7bf039c82a91294842e8f3d8d7d1630641e093))
* **build:** dispatch stake-reward-init sub-action intents (#157) ([ec34840](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ec3484041a48303aa3e39cafc1440d747bdc7d1d))
* **build:** dispatch governance-withdrawal-init sub-action intents (#157) ([835cbcd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/835cbcdb87791eaca73db144d9b26d6f565d581a))
* **build:** reject non-devnet networks for init intents (#157) ([c4893a5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c4893a58d7b037ae4ed420fb12407e71728c4073))
* **cli:** scaffold registry-init-wizard parser (#158) ([d42f723](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d42f7230fe02e2e608d30b5066338c004ad4e336))
* **tx:** registry-init-wizard seed-split + devnet guard (#158) ([0e75acf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0e75acf9f24c69da0b5e696f284c4ff2fb4dae57))
* **tx:** registry-init-wizard mint (#158) ([425f12d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/425f12d403dbfeb19f5ba746b2aee6bf52accd18))
* **tx:** registry-init-wizard reference-scripts (#158) ([8079260](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8079260f7b01cee7658e1fe4805715ed441f4c24))
* **cli:** scaffold stake-reward-init-wizard parser (#159) ([2187032](https://github.com/lambdasistemi/amaru-treasury-tx/commit/2187032e3ce185b7f066a11462d60536c75ddd61))
* **tx:** stake-reward-init-wizard script-account + devnet guard (#159) ([acdd2e2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/acdd2e26e9f4e67986bfde58b7bb8384096b31b2))
* **tx:** stake-reward-init-wizard plain-account (#159) ([61ce09e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/61ce09efdb290fa1466d6d85ec6e29634e5a58c5))
* **cli:** governance-withdrawal-init-wizard (#160) (#169) ([02e56ef](https://github.com/lambdasistemi/amaru-treasury-tx/commit/02e56ef1a32850342b10be86dcc6720c1785c2ed))
* **cli:** fresh DevNet registry bootstrap mode (#175) ([ae18b22](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ae18b22606b8380f9a9cdb15a0fefb3511fc732a))
* **smoke:** add DevNet CLI smoke host and vault preflight (#161) ([5ad2838](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5ad28389befacdadd71936ee7944e285c7bf25d9))
* **smoke:** drive registry and stake bootstrap via CLI (#161) ([aaccc34](https://github.com/lambdasistemi/amaru-treasury-tx/commit/aaccc343305d686dde70304edd911eb9b97522bd))
* **smoke:** live CLI registry-stake bootstrap + chain assertions (#161) ([542d7c3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/542d7c37d2b7ec2e4f59ba7ff9492c18cca57aae))
* **smoke:** extend CLI devnet smoke through governance withdrawal ([ebc83c5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ebc83c5fffeee0e3c3de34cb3c2c291c45467322))
* **smoke:** verify CLI disburse after materialization (#161) ([84b6cad](https://github.com/lambdasistemi/amaru-treasury-tx/commit/84b6cad3815f355f66a39614354240511a0a4c26))
* **transactions:** historical log directory for wizard + tx-build artifacts (#172) ([d81e106](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d81e1063be02d2040e2505358aa4987f196b1450))
* **transactions:** backfill 55 historical network_compliance USDM swaps (#174) ([9ebef9f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9ebef9f3b92c80c1fd4603a1f2bedbe154cad61f))
* **transactions:** recover 1 intent.json from /tmp scratch (#174) ([415e7e6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/415e7e6fc012221fcc1184044f5edf8cc73c7c94))
* **transactions:** log 2 pending rebuilt txs awaiting signatures (#174) ([ed9c4bf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ed9c4bf47b7ff8ff0598513e6c466bf1c5b820aa))
* **transactions:** swap-cancel a8bab7bf submitted on-chain (#174) ([7988acf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7988acfce1206a882565bd2e377f797efdaf0064))
* **transactions:** archive submitted txs after 205k disburse (#174) ([26752c2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/26752c271db743f2f71c0d44b42c501fb532db4a))

### Bug Fixes

* **docs:** use absolute URL for README link from mkdocs page ([dfc9ae4](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dfc9ae4b35fb49e182a4f18c2a98c33e7172d05e))

## [0.2.11.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.10.0...v0.2.11.0) (2026-05-16)

### Features

* **cli:** add --version flag and update-available banner (#141) ([b390a3c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b390a3c0cc63b9c077c9f8bd0a68f49edbb8dc38))

## [0.2.10.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.9.0...v0.2.10.0) (2026-05-16)

### Features

* **vault:** support addr_xsk imports ([43f8c2d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/43f8c2d31b27190386542ad45c639c504a80a7b8))
* **tx-build:** validate final transactions with tx-tools ([1f47e4a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1f47e4a7fce2528eeda82159d743dbdc22ffcf71))

### Bug Fixes

* **139:** emit "disburse" event for emergency top-up ([821be2f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/821be2f4ad79309cff7aca2182f983a605785094))

## [0.2.9.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.8.0...v0.2.9.0) (2026-05-15)

### Features

* support local devnet network identity ([dd07666](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dd07666f09ffb80f7d4e28daddaafc9abe5d72f9))
* **withdraw:** use provider reward queries ([bd7fa4f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bd7fa4f9c4e083d74d7c426be97706c3a6432883))
* add swap-wizard all-ada mode (#130) ([e30fe5f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e30fe5f3a93e4624a99a7c32ca4fa2722bbeb434))
* **128:** add age-backed vault witness flow ([e3f0d3b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e3f0d3b1372a9f6428d53b654b4b85e889be8ad2))

### Bug Fixes

* **rebase:** adapt withdraw resolver stub ([e358604](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e358604e76816c3dda7cde5f98e7e8818b2ef0cb))
* **report:** avoid public explorer links for devnet ([9b74732](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9b74732a1dba9eeec602cdcee48ae043ab85f94e))

## [0.2.8.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.7.1...v0.2.8.0) (2026-05-14)

### Features

* **116:** add explicit sundaeswap order cancel command ([ae215aa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ae215aa4de4dd483d90eccc8be444acbd3f9eed9))
* **116:** require at least two owners for swap cancels ([38a4789](https://github.com/lambdasistemi/amaru-treasury-tx/commit/38a478900ccf046beaae945d41201566e03baeff))
* **117:** add emergency top-up command ([27bcfbd](https://github.com/lambdasistemi/amaru-treasury-tx/commit/27bcfbddeb85f67a5194571b60d7f3d38b80e2d1))

### Bug Fixes

* **116:** centralize sundaeswap order constants ([feb7e82](https://github.com/lambdasistemi/amaru-treasury-tx/commit/feb7e82b9479b71f4430372ab7e4b9a0baafa56d))
* **116:** default sundaeswap order script ref on mainnet ([1cf92b2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1cf92b2bf82bc5bbf4664971e93c963933e84cc9))
* **117:** finalize emergency top-up wizard fee target ([48f6c82](https://github.com/lambdasistemi/amaru-treasury-tx/commit/48f6c827225ef13cda922a41d8c140f06525cc90))

## [0.2.7.1](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.7.0...v0.2.7.1) (2026-05-14)

### Bug Fixes

* **109:** UTF-8-safe treasury-inspect output under any locale ([a3b3004](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a3b3004af12d508a7a92bc0c5ad45ac23a6e61e4))

## [0.2.7.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.6.0...v0.2.7.0) (2026-05-14)

### Features

* **109:** parse SundaeSwap order datum into ParsedSwapOrder ([12767e7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/12767e72a33dfedd36d569b940b793c1e40c6fb4))
* **109:** treasury-inspect report assembly + JSON/human render + golden ([774aefc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/774aefca2f500b23fdd198eea979e20c58d11192))
* **109:** treasury-inspect JSON Schema + schema-check gate ([79e4ca0](https://github.com/lambdasistemi/amaru-treasury-tx/commit/79e4ca0e06bb4cf3c7c600299c6308cee65bf7e1))
* **109:** treasury-inspect CLI + N2C glue + smoke ([826dd36](https://github.com/lambdasistemi/amaru-treasury-tx/commit/826dd36fd962e4e79e4ad1d922e232d85b21dbf9))

## [0.2.6.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.5.1...v0.2.6.0) (2026-05-14)

### Features

* **110:** derived quote provenance type and audit encoder ([26eff15](https://github.com/lambdasistemi/amaru-treasury-tx/commit/26eff159edb46c45002a39fa927d55d97e855b52))
* **110:** remove live quote retrieval from swap-wizard ([a7bd8a5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a7bd8a57ae602b0f5052478d0db48d1a522c7053))
* **110:** replace coingecko-ada-usd with derived coingecko-ada-usdm in swap-quote ([0b7a816](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0b7a816bb6d94c048bfa23261902bd916322ff59))
* **106:** envelope-* wrap commands ([f1fb4c4](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f1fb4c4398096f99ab4d688a8f779dce05d78721))
* **106:** de-envelope unwrap command ([bf95e59](https://github.com/lambdasistemi/amaru-treasury-tx/commit/bf95e59f63d44f02be5aefd65c9c28a40ac6d6c7))

### Bug Fixes

* **108:** bare hex txid on submit stdout and stderr ([d05b829](https://github.com/lambdasistemi/amaru-treasury-tx/commit/d05b829df9936286af89a6a31ab9a7203270669c))

## [0.2.5.1](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.5.0...v0.2.5.1) (2026-05-13)

### Bug Fixes

* **102:** accept bare WitVKey alongside [0, WitVKey] envelope ([cc1ef53](https://github.com/lambdasistemi/amaru-treasury-tx/commit/cc1ef53599ec24a0de6646697dcc99d408fb7802))

## [0.2.5.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.4.0...v0.2.5.0) (2026-05-13)

### Features

* **095:** add attach-witness and submit CLI commands ([962795f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/962795f5c315da3b3ed23e9b13f21558c953fd5e))

### Bug Fixes

* **097:** bundle CA store in Linux release artifacts ([b3da20e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b3da20ed155c088ad8fc106f77b7792f837cbcc6))
* **094:** derive CoinGecko User-Agent from cabal version ([377713f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/377713f635300636f2fb62cfd3ef08488b1defe2))

## [0.2.4.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.3.0...v0.2.4.0) (2026-05-12)

### Features

* **088:** swap-wizard validity follows chain horizon ([14a9ccf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/14a9ccf138474fd6ff5a3ed5e53927c7e460e6ce))
* **088:** disburse-wizard validity follows chain horizon ([0c99c1d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0c99c1defbf2fb20ed60f7a1e60ad4911cb6fdec))
* **088:** withdraw-wizard validity follows chain horizon ([b01c7e2](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b01c7e217fb71df333c986987ccc2682fc5357af))

### Bug Fixes

* **091:** distribute swap-order remainder; no dust outputs ([cafd3a7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/cafd3a71f5a28d66924d86c07e52947ee744dac4))

## [0.2.3.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.2.0...v0.2.3.0) (2026-05-11)

### Operator Notes

* `disburse-wizard` now supports the unified disburse build flow for USDM.
  USDM is the default disbursement unit; ADA remains available with
  `--unit ada`.
* USDM disbursements select treasury inputs for both the requested token
  amount and the ADA deposit needed by beneficiary outputs while preserving
  unrelated assets and leftover value.
* The README and MkDocs operator pages now document the wizard-to-`tx-build`
  flow, the USDM default, and the ADA override.
* `tx-build` reports builder failures through the normalized CLI error path.
* `swap-wizard` only requires wallet fee slack from wallet inputs.

### Maintainer Notes

* CLI dispatch was split into smaller command modules and option parsers.
  Command names and documented user-facing options are preserved.

### Features

* **disburse:** add USDM unified build support ([a99441a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a99441a2efacc1ab9b61803bc3bf5210b1877804))

### Bug Fixes

* **swap-wizard:** require only fee slack from wallet ([7587d20](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7587d205c3fef9fe859e06aca3edca3283d3b7e6))
* **tx-build:** normalize builder failures ([c2ae1aa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c2ae1aadc76b56390468c65a61c0355fb7f54f33))

## [0.2.2.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.1.1...v0.2.2.0) (2026-05-11)

### Features

* **006:** implement withdraw intent contract ([73b1fce](https://github.com/lambdasistemi/amaru-treasury-tx/commit/73b1fce19cef4ab318876ffebd8679262974f887))
* **006:** pure withdraw-wizard translation ([a0be2c0](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a0be2c0be70022c2620772334237de3486e86966))
* **006:** resolve withdraw wizard environment ([4ccbda1](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4ccbda186c7d6bfb67bd8cffe90bcbee9d86c743))
* **006:** withdraw-wizard CLI runner ([f3d7bad](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f3d7bad7cd7d1783d9cbe78e3378dc56ea87e699))
* **006:** wire live withdraw rewards query ([37d6e92](https://github.com/lambdasistemi/amaru-treasury-tx/commit/37d6e92de2755cf955c2931e167cc4e2648b5d68))
* **006:** typed withdraw zero-rewards result ([5519f8c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5519f8ca87185fd4aa91a9f2f57b4a7fde93432c))
* **006:** no-op withdraw zero rewards ([99f08bc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/99f08bc45814013f9cb1e21451eee25b45138dc8))
* **006:** wire withdraw build dispatcher ([5ab9364](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5ab93646af6b74b6eff5db72e26f7ec7d5e0f745))
* **006:** implement withdraw runner ([de25174](https://github.com/lambdasistemi/amaru-treasury-tx/commit/de25174bf66bbf130bfc8b4e682142527fc15d83))
* **intent-json:** add wallet extraTxIns field ([4f1cc16](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4f1cc16a8869c71c7427ead672b444ae7251000c))
* **swap-wizard:** accept extra wallet inputs in env ([b3a1fa7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/b3a1fa73eb8eecdac4217c6a9747e5031c6fdaab))
* **swap:** add extra wallet inputs to intent ([77a19aa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/77a19aa5e36a1054bc11279f6932a85b5c8d6cc2))
* **intent-json:** parse extra wallet inputs ([cf435cf](https://github.com/lambdasistemi/amaru-treasury-tx/commit/cf435cf3cf7aa0c0773063d1e261fbb1b9eac0ab))
* **swap-wizard:** emit extra wallet inputs ([abe646c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/abe646c77f50b974d7ade8da915811203dda57fe))
* **swap-wizard:** aggregate wallet fuel inputs ([639170a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/639170a4bf7f628532f1493e518d0db4f0a5001f))
* **swap-wizard:** render wallet shortfalls ([0cc6c04](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0cc6c041ad2f862394a34c31f9cfdc7adb0c3702))
* **072:** establish transaction report contract ([06a1be3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/06a1be30558319feca852db781d4f30d0699dd37))
* **072:** build deterministic transaction reports ([995d17f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/995d17fd31206b4691a931cca65d51467bbfed87))
* **072:** account swap wallet report facts ([34d9b83](https://github.com/lambdasistemi/amaru-treasury-tx/commit/34d9b83478d1dadad16fb96b460ebc1df8d0a205))
* **072:** account swap treasury report facts ([9271cfa](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9271cfa0748d9594e305c3bb230f2d15e68847ba))
* **072:** classify swap report outputs ([9d3e6e0](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9d3e6e0526ce325a9304c550a5efbc186fc40e3d))
* **072:** report signer source requirements ([4cc840a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4cc840a3ac5bd420512802f455ed31257f72cc73))
* **072:** report validation metadata facts ([50d3577](https://github.com/lambdasistemi/amaru-treasury-tx/commit/50d35775096fb4ee154e6208476b970e200ea602))
* **072:** add tx-build report writer ([942794d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/942794ddaf433f522939447ea5b3220a3e579713))
* **070:** derive quote swap parameters ([fa2762f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fa2762f5b8e3d74d18aea74ce43af7dc0ae4dab7))
* **070:** add swap quote affordability checks ([6d8f866](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6d8f866a7dc3fe17d46691cccf025dadc8cddcb6))
* **070:** add swap quote audit JSON ([11ecbb7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/11ecbb747a12e1e94f4b29985c7783a4a60cd37b))
* **070:** add swap quote source parser ([ee4b745](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ee4b745557fe8a33d5476bc79c767679b1235959))
* **070:** add swap quote composite runner ([a56ec32](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a56ec320f5fdd99382a9c7d5b3f8fa34167ea82e))
* **report-render:** start specs scaffold for issue #74 ([76d1564](https://github.com/lambdasistemi/amaru-treasury-tx/commit/76d1564994368f3e03b2e31a383cba9525d977d6))
* **report-render:** emit tx-build output envelope ([1d713e6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/1d713e664e1fb66eaa13e65a164cae224e6ab519))
* **report-render:** add pure markdown renderer ([f6a449e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f6a449e7c5214144933543c0441921b96727c5b6))
* **report-render:** derive validity UTC times ([0c5adf4](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0c5adf4544342854265fe2d0fdd3ddbdc7eeed6f))
* **report-render:** add swap markdown golden ([0419dd5](https://github.com/lambdasistemi/amaru-treasury-tx/commit/0419dd5271ecc3ea570348da7aad480960182f05))
* **report-render:** resolve rendered identities ([4a789fb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4a789fbc37facbbc459987e360d676cc41117443))
* **report-render:** add pipe-native CLI ([c614352](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c6143529ed0e06a9e6c746747570e3bb75017318))
* **report-render:** add operator review helper ([de7fb57](https://github.com/lambdasistemi/amaru-treasury-tx/commit/de7fb5705c333a93dafc6f8883f1a697e94da8fc))

### Bug Fixes

* **rebase:** adapt to withdraw-wizard merge ([41b48bc](https://github.com/lambdasistemi/amaru-treasury-tx/commit/41b48bc8de8c04e5cabc38c24e915b311a2b36de))
* **tx-build:** include wallet extras in chain-context fetch ([62d8185](https://github.com/lambdasistemi/amaru-treasury-tx/commit/62d81858d2bca4ea68c6b1dc271953f5b751038c))
* **nix:** expose checks as runCommand wrappers around writeShellApplication apps ([46317ad](https://github.com/lambdasistemi/amaru-treasury-tx/commit/46317adb61865e534202a778175544122d470331))
* **008:** fund swap order overhead from treasury ([632020f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/632020f6358545aef2d1924cfabdf006cd9acf7d))
* **070:** derive quote swap amounts from emitted rate ([c4eed14](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c4eed14ec04d72d917d19718e4fbf35a4f974a0e))
* **swap-wizard:** restore quote-derived pipe flow ([652f413](https://github.com/lambdasistemi/amaru-treasury-tx/commit/652f413337c2074f80bcbaa4bd500505def350aa))

## [0.2.1.1](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.1.0...v0.2.1.1) (2026-05-07)

### Bug Fixes

* probe tx-build N2C magic with LSQ ([5019465](https://github.com/lambdasistemi/amaru-treasury-tx/commit/5019465f8fa92f2985a2b4c1e92497734fe7055f))

## [0.2.1.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.2.0.0...v0.2.1.0) (2026-05-07)

### Features

* **004:** phase 1 — module + test stubs for disburse-wizard ([a89bc21](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a89bc210afa5c550de7e2a806f0386a85d0f076b))
* **004:** route ADA disburse through unified tx-build ([dc8ad18](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dc8ad18a3111920be5314b4b168d67171063a5cb))
* **004:** add disburse treasury selection helpers ([a231507](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a231507a6f183e6298f80a749756181f463d17cd))

## [0.2.0.0](https://github.com/lambdasistemi/amaru-treasury-tx/compare/v0.1.1.0...v0.2.0.0) (2026-05-06)

### Breaking Changes

* infer swap-wizard scope owner signer ([78366ff](https://github.com/lambdasistemi/amaru-treasury-tx/commit/78366ff8f0f1cf13d79a611f1f7d98effc4dc319))

### Bug Fixes

* **release:** provide gh on linux publisher (#37) ([cbb910c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/cbb910cc9216b2b95f4144a1afae871d4c9a2c93))
* **release:** reuse only open release PRs ([6abefed](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6abefed741b2451103507a5856fdff371a3daa27))
* **docs:** use mermaid2.fence_mermaid (not _custom) so diagrams render ([ff05d93](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ff05d932740f8a53039691a6d8bee29919240ad9))

## [0.1.1.0](https://github.com/lambdasistemi/amaru-treasury-tx/releases/tag/v0.1.1.0) (2026-05-05)

### Features

* **spec:** treasury transaction CLI (#001) ([29e5a40](https://github.com/lambdasistemi/amaru-treasury-tx/commit/29e5a4035065120e8a489de005b0baf74059fc5d))
* **plan:** treasury transaction CLI plan + Phase 0/1 artifacts (#001) ([c307e4a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/c307e4ae9546c711544748f14a58f28a322b2fd3))
* **tasks:** treasury transaction CLI task breakdown (#001) ([01812f0](https://github.com/lambdasistemi/amaru-treasury-tx/commit/01812f0088a5f27489ed4e7825566b538ca02ddf))
* **scaffold:** Phase 1 — nix flake + cabal + justfile + real CI (T001-T010) ([7c2628a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7c2628aff946da65473ac92afd8f70ba17d6d2c8))
* **lib:** Amaru.Treasury.Scope (T011, T012) ([a855a89](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a855a89c4a173d362b044829f7c8893dc073714f))
* **infra:** release-please + MkDocs site + Pages workflow ([756ea49](https://github.com/lambdasistemi/amaru-treasury-tx/commit/756ea49710743cce46ba01171247dbcc8933e613))
* **lib:** Constants + Metadata parser + fixture (T013-T016) ([11ba820](https://github.com/lambdasistemi/amaru-treasury-tx/commit/11ba820a5647116d6e95dc32e56e14efb2622e4d))
* **lib:** Summary JSON encoder (T026, T027) ([51e31f6](https://github.com/lambdasistemi/amaru-treasury-tx/commit/51e31f68deee47987626a9ac8a96cc6f714cc7a8))
* **lib:** Redeemer ToData (T017, T018) ([ce3abb9](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ce3abb9fc4932fd11d6d63145d10099b81e8be77))
* **lib:** Backend alias + Backend.N2C constructor (T019, T020) ([fb94048](https://github.com/lambdasistemi/amaru-treasury-tx/commit/fb94048262e16cf3304193a103598bcd3e93a5af))
* **lib:** Validity.computeUpperBound (T025) ([681b02b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/681b02b7948d40c64d210833dac56ddecd206664))
* **lib:** UtxoSelect with property tests (T021, T022) ([f28052a](https://github.com/lambdasistemi/amaru-treasury-tx/commit/f28052a1e9a801daa5534e218a69860ff101928e))
* **lib:** frozen pparams fixture + loader (T029) ([04c960b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/04c960bc5030e4475d6e40b24d7eb9c0e1c9507f))
* **lib:** LedgerParse helpers (Phase 3 prep) ([dca984c](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dca984cbc0903aeef426d18f2c7c1ac862b7a838))
* **lib:** Tx.Withdraw program + structural smoke test ([48c63b8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/48c63b86c8319c5717207317da61c560446d1e4f))
* **lib:** Tx.Disburse program (ADA disburse, US1) ([774469d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/774469d08797bb645f1541785fb09da412a85ebd))
* **lib:** Tx.Swap program (multi-output disburse for swap.sh) ([45f3af8](https://github.com/lambdasistemi/amaru-treasury-tx/commit/45f3af85eddd998f26b43b4597734d17519dbfca))
* **lib:** Amaru.Treasury.AuxData (rationale label 1694) ([6bcfa02](https://github.com/lambdasistemi/amaru-treasury-tx/commit/6bcfa021b1e743f8bade25cd6c98ce5cfd2a19b9))
* **app:** swap-probe — live mainnet parity harness ([a06dbea](https://github.com/lambdasistemi/amaru-treasury-tx/commit/a06dbea056de260f5fc023b8dce8edfc2747d6d6))
* **lib:** ChainContext fixture loader ([8a3e213](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8a3e213ecefdd83fc54269b271a34f929d85097c))
* **release:** macOS Homebrew + Linux AppImage/DEB/RPM ([37fc8b7](https://github.com/lambdasistemi/amaru-treasury-tx/commit/37fc8b756f7fda526eaf4123f29a183bdd06fdaf))
* **release:** workflow_dispatch + uploadable workflow artifacts ([457dbd3](https://github.com/lambdasistemi/amaru-treasury-tx/commit/457dbd32cea7d0d0c00ab93544788e83c8fdf8b8))
* **release:** replace release-please with cabal planner ([ea40990](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ea409904824d3668ce9146cf08955fdc020400a3))
* verify registry anchors from local metadata ([db56c70](https://github.com/lambdasistemi/amaru-treasury-tx/commit/db56c70938cf9ae66aa0ef614b11e4ed4bf86082))
* **002:** swap-wizard MVP — typed answers + pure translation to SwapIntentJSON ([ddc6640](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ddc66400c9b6701e5a6e477892f4db7e4c87923a))
* **002:** swap-wizard subcommand + Provider-IO resolver ([00af152](https://github.com/lambdasistemi/amaru-treasury-tx/commit/00af152403885ee869363aba5ab36036c0224088))
* **002:** human-friendly swap-wizard CLI ([7164f9f](https://github.com/lambdasistemi/amaru-treasury-tx/commit/7164f9fd19191b8b0a2fc8c1d4b27487195c132b))
* **002:** mainnet networkConstants + --chunk-ada + recreate golden ([dd2d89b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dd2d89b5a4e4e4f1803432cd8d967c26c631439f))
* **002:** drop --network; derive name from --network-magic ([97a559b](https://github.com/lambdasistemi/amaru-treasury-tx/commit/97a559bf4659e39e059ab0cfb87347d784b2679b))
* **002:** USDM-as-input + --split rename ([9f8e047](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9f8e0479e5f39450e33f13b5cf8d1c91748751b4))
* **002:** --network NAME as alternative to --network-magic ([e499a54](https://github.com/lambdasistemi/amaru-treasury-tx/commit/e499a542e29fd1097005533bd162c6f41b31ecc3))
* **002:** consume verified local metadata in swap wizard ([574d488](https://github.com/lambdasistemi/amaru-treasury-tx/commit/574d488c5e7ad84abe6ae0ee3a727996680be1a0))
* **002:** tracer-driven step log + non-interactive wizard ([ddbec7e](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ddbec7e588d816723976ffb3dcbcb451059754b2))
* **002:** pipe wizard | swap by defaulting --intent to stdin ([ddf9023](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ddf90238537820151d9b4d80134a4cc6e710a269))
* tracer-driven step log for the swap subcommand ([94cb743](https://github.com/lambdasistemi/amaru-treasury-tx/commit/94cb7433714119246f6b3b3b6a623d8bc5345f3b))

### Bug Fixes

* dead code, Word8 TxIn index, and read(show) test pattern ([8b57a10](https://github.com/lambdasistemi/amaru-treasury-tx/commit/8b57a100fc82977bff7559e95d06ba565f0588fc))
* **003:** query registry anchors by TxIn instead of script address ([104f6ad](https://github.com/lambdasistemi/amaru-treasury-tx/commit/104f6ad25fc17aab159f28d86ba1dec9d3fc62b3))
* **002:** catch IOException in loadRegistry ([dce3e6d](https://github.com/lambdasistemi/amaru-treasury-tx/commit/dce3e6d72fae85b1488aa061d164cd48be58d9e7))
* **002:** permissionsRewardAccount + intent.json deployed_at labels ([9db3970](https://github.com/lambdasistemi/amaru-treasury-tx/commit/9db397013191a59346d4158c69a17aa4c3d57a9e))
* **docs:** wire mermaid2 custom fence so diagrams render ([4d7e8bb](https://github.com/lambdasistemi/amaru-treasury-tx/commit/4d7e8bbb4e2c99ab89f9b516b8264edbe4880824))
* **release:** preserve cabal version formatting (#36) ([ff795ba](https://github.com/lambdasistemi/amaru-treasury-tx/commit/ff795ba7eb5c6b55d339f3c53fb2f2c4bb6584b6))
