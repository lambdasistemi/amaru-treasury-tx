# Functions model — 528 (names binding; types indicative)

| id | name | arguments | result | effects |
|---|---|---|---|---|
| fn-render | `renderBundle` | network, intent, built transaction (BuildResult or its CBOR + resolved inputs), served producers | bundle value, or an error naming an unresolvable input | pure |
| fn-signers | `bundleSigners` | network, transaction body, resolved spent + collateral inputs | signer addresses, or an error naming an unresolvable input | pure |
| fn-collect | `collectProducers` | producer source, transaction body | all producers, or the first not-served reference | IO only through the source |
| fn-encode | `encodeBundle` | bundle | JSON bytes | pure |
| fn-live | `liveProducerSource` | the node/indexer inputs tx-build already has | producer source | none today |
| fn-opt | `TxBuildOpts.tboBundlePath` | — | `Maybe FilePath`, flag `--bundle FILE` | — |
