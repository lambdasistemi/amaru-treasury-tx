{
  description =
    "Build Amaru treasury transactions (disburse, reorganize, withdraw)";
  nixConfig = {
    extra-substituters = [ "https://cache.iog.io" ];
    extra-trusted-public-keys =
      [ "hydra.iohk.io:f/Ea+s+dFdN+3Y/G+FDgSq+a5NEWhJGzdjvKNGv0/EQ=" ];
  };
  inputs = {
    haskellNix = {
      url =
        "github:input-output-hk/haskell.nix/8b447d7f57d62fab9249f79bb916bc891e29b9d0";
      inputs.hackage.follows = "hackageNix";
    };
    hackageNix = {
      url =
        "github:input-output-hk/hackage.nix/b6b4aa4bd699f743238da45c7f43da5a26a822f7";
      flake = false;
    };
    nixpkgs.follows = "haskellNix/nixpkgs-unstable";
    lintNixpkgs.url =
      "github:NixOS/nixpkgs/647e5c14cbd5067f44ac86b74f014962df460840";
    flake-parts.url = "github:hercules-ci/flake-parts";
    bundlers = {
      url = "github:NixOS/bundlers";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dev-assets = {
      url = "github:paolino/dev-assets";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.bundlers.follows = "bundlers";
    };
    iohkNix = {
      url =
        "github:input-output-hk/iohk-nix/f444d972c301ddd9f23eac4325ffcc8b5766eee9";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    CHaP = {
      url =
        "github:intersectmbo/cardano-haskell-packages/887d73ce434831e3a67df48e070f4f979b3ac5a6";
      flake = false;
    };
    cardano-node = {
      url = "github:IntersectMBO/cardano-node/10.7.0";
    };
    # Witness-collection coordinator. Pinned by commit so CI
    # runs `#cardano-multisig-server` from this input — never
    # the `/code/cardano-multisig` local dev path baked into the
    # `treasury-swap-via-coordinator` smoke's fallback. Bumping
    # it is a deliberate flake.lock update.
    cardano-multisig = {
      url =
        "github:lambdasistemi/cardano-multisig/ecac19717cd1af9bdd8f17a4134915be68ee3ba0";
    };
    # SundaeSwap V3 contracts, pinned at the same commit the
    # embedded `order.spend` blob and `Amaru.Treasury.Sundae`
    # constants track. The `treasury-swap-via-coordinator` smoke
    # copies this source to a writable dir and runs `aiken build`
    # (via the flake's pinned `pkgs.aiken`) to regenerate the
    # unapplied blueprint for a fresh devnet pool — so the DEX is
    # never a stale vendored copy. `flake = false`: consumed as a
    # source tree only.
    sundae-contracts = {
      url =
        "github:SundaeSwap-finance/sundae-contracts/be33466b7dbe0f8e6c0e0f46ff23737897f45835";
      flake = false;
    };
    # PureScript toolchain for the Halogen dashboard frontend
    # (slice T012+). Lambdasistemi house pattern — same overlays
    # /code/graph-browser-view-export-import and
    # /code/cardano-mpfs-browser use.
    purescript-overlay = {
      url =
        "github:paolino/purescript-overlay/fix/remove-nodePackages";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mkSpagoDerivation = {
      url = "github:jeslie0/mkSpagoDerivation";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Upstream Amaru 2026 treasury journal — single source of
    # truth for `journal/2026/metadata.json`. Pinned by commit
    # so the deployed dashboard's metadata is fully content-
    # addressed and bumping it requires a flake.lock update.
    #
    # Pinned to the PR-20 branch
    # (https://github.com/pragma-org/amaru-treasury/pull/20)
    # which pads the contingency `registry_script.hash` to 28
    # bytes; upstream `main` HEAD as of 2026-05-22 still ships
    # a 55-char hash (typo, missing one nibble) that fails
    # script-hash validation. Bump to a merge commit once the
    # PR lands on `main`.
    amaru-treasury = {
      url =
        "github:pragma-org/amaru-treasury/fb1937964196b061ddc4f247d2de11a13745d541";
      flake = false;
    };

    # browser-json-tree — typed Halogen JSON tree renderer +
    # click behaviour, extracted from this repo so other
    # projects can consume it.  Pinned at the merge commit
    # of the initial extraction PR so the dashboard's JSON
    # rendering is reproducible across rebuilds.  Flake is
    # disabled because we only consume the spago `src/` +
    # `dist/` payloads; the library's own flake outputs
    # (purs-overlay etc.) would conflict with ours.
    browser-json-tree = {
      url =
        "github:lambdasistemi/browser-json-tree/970657fd515259d8ba745fbb82a3a43fc9531b08";
      flake = false;
    };

    # cardano-wallet-tools: `cwt`, the reader of the bundles
    # `tx-build --bundle` writes (#528). Used only by the `bundle-cwt`
    # check and the `bundle-devnet-smoke` app, never linked into the
    # shipped binary. Pinned at 608e0f6 (the bundle format this writer
    # targets); bump after cardano-wallet-tools#43.
    cardano-wallet-tools = {
      url =
        "github:lambdasistemi/cardano-wallet-tools/608e0f6666667c6d9158b86bb945f80036b84a73";
    };
  };

  outputs = inputs@{ self, nixpkgs, lintNixpkgs, flake-parts
    , haskellNix, hackageNix, iohkNix, CHaP, cardano-node
    , amaru-treasury, purescript-overlay, mkSpagoDerivation
    , browser-json-tree, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" "aarch64-darwin" ];
      perSystem = { system, ... }:
        let
          pkgs = import nixpkgs {
            overlays = [
              iohkNix.overlays.crypto
              haskellNix.overlay
              iohkNix.overlays.haskell-nix-crypto
              iohkNix.overlays.cardano-lib
            ];
            inherit system;
          };
          lintPkgs = import lintNixpkgs { inherit system; };
          indexState = "2026-02-17T10:15:41Z";
          indexTool = { index-state = indexState; };
          cardanoNodeClientsSrc = pkgs.fetchgit {
            url = "https://github.com/lambdasistemi/cardano-node-clients";
            rev = "38fc1917ba475b90edd974576e1c71790d165532";
            sha256 = "09i3ysv7650imhd4b26cwybjckfs8qfv75kh1r6511zyjvmxykrh";
          };
          # The devnet genesis, with a widened `maxTxSize`. The Sundae
          # scoop's `find_settings_datum` reads the FIRST reference
          # input, so the settings UTxO must sort below the pool, order
          # and pool_stake script reference inputs. The smoke guarantees
          # that deterministically by co-locating the settings output and
          # all three reference scripts in one transaction (settings at
          # index 0), whose body carries the ~15.7 KiB pool reference
          # script and so exceeds the 16 KiB mainnet limit. 40 KiB leaves
          # comfortable headroom and stays well below `maxBlockBodySize`
          # (64 KiB). Only permits larger transactions; every other
          # devnet transaction is unaffected.
          devnetGenesis =
            pkgs.runCommand "cardano-node-clients-devnet-genesis" { } ''
              cp -r ${cardanoNodeClientsSrc}/e2e-test/genesis $out
              chmod -R u+w $out
              substituteInPlace $out/shelley-genesis.json \
                --replace '"maxTxSize": 16384' '"maxTxSize": 40960'
            '';
          cabalLines =
            pkgs.lib.splitString "\n"
            (builtins.readFile ./amaru-treasury-tx.cabal);
          packageVersionLine = pkgs.lib.findFirst
            (line: builtins.match "version:[[:space:]]*.*" line != null)
            (builtins.throw "missing version field in amaru-treasury-tx.cabal")
            cabalLines;
          packageVersion = builtins.elemAt
            (builtins.match
              "version:[[:space:]]*([0-9]+(\\.[0-9]+)*)"
              packageVersionLine)
            0;
          fix-libs = { lib, pkgs, ... }: {
            packages.cardano-crypto-praos.components.library.pkgconfig =
              lib.mkForce [ [ pkgs.libsodium-vrf ] ];
            packages.cardano-crypto-class.components.library.pkgconfig =
              lib.mkForce
              [ [ pkgs.libsodium-vrf pkgs.secp256k1 pkgs.libblst ] ];
            packages.cardano-lmdb.components.library.pkgconfig =
              lib.mkForce [ [ pkgs.lmdb ] ];
            packages.cardano-ledger-binary.components.library.doHaddock =
              lib.mkForce false;
            packages.plutus-core.components.library.doHaddock =
              lib.mkForce false;
            packages.plutus-ledger-api.components.library.doHaddock =
              lib.mkForce false;
            packages.plutus-tx.components.library.doHaddock =
              lib.mkForce false;
          };
          fix-libs-linux = { lib, pkgs, ... }: {
            packages.blockio-uring.components.library.pkgconfig =
              lib.mkForce [ [ pkgs.liburing ] ];
          };
          project = pkgs.haskell-nix.cabalProject' {
            name = "amaru-treasury-tx";
            src = ./.;
            compiler-nix-name = "ghc9123";
            shell = {
              withHoogle = true;
              tools = { cabal = indexTool; };
              buildInputs = [
                lintPkgs.haskellPackages.cabal-fmt
                lintPkgs.haskellPackages.fourmolu
                lintPkgs.haskellPackages.hlint
                pkgs.just
                pkgs.curl
                pkgs.cacert
                pkgs.apache-jena
                pkgs.lmdb
                cardano-node.packages.${system}.cardano-cli
                cardano-node.packages.${system}.cardano-node
              ] ++ pkgs.lib.optionals pkgs.stdenv.isLinux [
                pkgs.liburing
              ];
              shellHook = ''
                export SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
                export E2E_GENESIS_DIR=${devnetGenesis}
              '';
            };
            modules = [ fix-libs ]
              ++ pkgs.lib.optionals pkgs.stdenv.isLinux
                [ fix-libs-linux ];
            inputMap = {
              "https://chap.intersectmbo.org/" = CHaP;
            };
          };
          components = project.hsPkgs.amaru-treasury-tx.components;
          cqRdf =
            pkgs.symlinkJoin {
              name = "cq-rdf-cardano-ledger-rdf";
              paths =
                [ project.hsPkgs."cardano-ledger-rdf".components.exes."cq-rdf" ];
              meta.mainProgram = "cq-rdf";
            };
          # The upstream metadata journal as a content-addressed
          # Nix store path. `nix/metadata.nix` is the single
          # access point — every consumer (checks, image, the
          # eventual API binary's runtime config) reads through
          # it so the flake-input bump is the only knob.
          treasuryMetadata = import ./nix/metadata.nix {
            inherit pkgs;
            amaruTreasurySrc = amaru-treasury;
          };
          # The build-time recent-txs manifest baked into the
          # image. Sourced from the in-repo committed archive
          # at `transactions/2026/`; see nix/recent-txs.nix.
          recentTxs = import ./nix/recent-txs.nix {
            inherit pkgs;
            transactionsDir = ./transactions/2026;
          };
          # ISO-8601 stamp of the flake source's last-modified
          # time. Reproducible (same commit → same value);
          # surfaces as biBuildTime in /v1/version.
          buildTimeISO =
            let t = self.lastModified or 0;
            in pkgs.lib.substring 0 19
                 (pkgs.lib.replaceStrings [ " " ] [ "T" ]
                   (builtins.readFile (pkgs.runCommand
                     "amaru-treasury-build-time" { } ''
                       date -u -d @${toString t} \
                         '+%Y-%m-%dT%H:%M:%SZ' > $out
                     '')))
            + "Z";
          buildIdentity = import ./nix/build-identity.nix {
            inherit pkgs treasuryMetadata recentTxs;
            gitCommit =
              self.shortRev or self.dirtyShortRev or "dirty";
            buildTime = buildTimeISO;
          };
          # PureScript-flavoured nixpkgs (different overlay set
          # from the haskell.nix pkgs). Used solely to build the
          # frontend bundle — its outputs flow into the image via
          # `nix/docker.nix` (T023).
          frontendPkgs = import nixpkgs {
            inherit system;
            overlays = [
              purescript-overlay.overlays.default
              mkSpagoDerivation.overlays.default
            ];
          };
          frontend = import ./nix/frontend.nix {
            pkgs = frontendPkgs;
            src = ./frontend;
            browserJsonTree = browser-json-tree;
          };
          image = import ./nix/docker.nix {
            inherit pkgs treasuryMetadata recentTxs
              buildIdentity frontend;
            apiExe = amaru-treasury-tx-api;
          };
          checks = import ./nix/checks.nix {
            inherit pkgs components lintPkgs
              treasuryMetadata recentTxs buildIdentity
              frontend image rdfRuntimeInputs;
            cwt = inputs.cardano-wallet-tools.packages.${system}.cwt;
            src = ./.;
          };
          checkApps = import ./nix/apps.nix { inherit pkgs checks; };
          # #440 hardening — run the `treasury-swap-via-coordinator`
          # devnet e2e in CI, mirroring cardano-multisig's
          # `devnet-publish-smoke`. Boots the pinned devnet
          # (`devnetGenesis`), the pinned `cardano-multisig`
          # coordinator (from the flake input, not the
          # `/code/cardano-multisig` dev path), and an aiken-built
          # fresh Sundae pool, then drives the full coordinator
          # swap through the devnet-tests binary.
          #
          # Exposed as an app only — NOT a `nix flake check`:
          # `aiken build` fetches the Sundae stdlib dependencies
          # over the network, which the sandboxed check derivation
          # forbids. `nix run` (like cardano-multisig's job) has
          # network. `AIKEN` pins the compiler to the flake's
          # `pkgs.aiken` so no unpinned `nix run github:…/aiken`.
          treasuryCoordinatorSmoke = pkgs.writeShellApplication {
            name = "treasury-swap-via-coordinator-smoke";
            runtimeInputs = [
              components.tests.devnet-tests
              cardano-node.packages.${system}.cardano-node
              cardano-node.packages.${system}.cardano-cli
              pkgs.aiken
              pkgs.curl
              pkgs.cacert
              pkgs.git
              pkgs.coreutils
            ];
            text = ''
              export SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
              export E2E_GENESIS_DIR=${devnetGenesis}
              export CARDANO_MULTISIG_SERVER=${
                inputs.cardano-multisig.apps.${system}.cardano-multisig-server.program
              }
              export AIKEN=${pkgs.aiken}/bin/aiken
              export DEVNET_SMOKE_PHASE=treasury-swap-via-coordinator

              work="$(mktemp -d)"
              export HOME="$work/home"
              mkdir -p "$HOME"

              # aiken build writes plutus.json into the checkout, so
              # copy the read-only flake-input source to a writable dir.
              export SUNDAE_CONTRACTS_DIR="$work/sundae-contracts"
              cp -r --no-preserve=mode \
                ${inputs.sundae-contracts} "$SUNDAE_CONTRACTS_DIR"
              chmod -R u+w "$SUNDAE_CONTRACTS_DIR"

              export DEVNET_SMOKE_RUN_DIR="$work/run"

              cd "$work"
              devnet-tests --match "treasury-swap-via-coordinator"
            '';
          };
          # #528 — the cardano-wallet-tools round trip on a devnet:
          # `tx-build --bundle`, `cwt sign` per signer, `attach-witness`,
          # `submit`, with the fee-wallet negative control. It is the
          # `bundle` phase of the shipped-CLI devnet smoke, so it boots
          # through `devnet-cli-smoke-host` and needs no network.
          # Exposed as an app only: it needs a node process.
          bundleDevnetSmoke = pkgs.writeShellApplication {
            name = "bundle-devnet-smoke";
            runtimeInputs = [
              components.exes.devnet-cli-smoke-host
              components.exes.amaru-treasury-tx
              inputs.cardano-wallet-tools.packages.${system}.cwt
              cardano-node.packages.${system}.cardano-node
              pkgs.jq
              pkgs.coreutils
              pkgs.findutils
              pkgs.gnugrep
            ];
            text = ''
              export E2E_GENESIS_DIR=${devnetGenesis}
              export AMARU_TREASURY_TX_EXE=${components.exes.amaru-treasury-tx}/bin/amaru-treasury-tx
              export CWT_EXE=${inputs.cardano-wallet-tools.packages.${system}.cwt}/bin/cwt

              work="$(mktemp -d)"
              export HOME="$work/home"
              mkdir -p "$HOME"

              # the host runs scripts/smoke/smoke.sh relative to the
              # working directory
              cd ${./.}
              devnet-cli-smoke-host \
                --run-dir "$work/run" \
                --phase bundle \
                --timeout-seconds 900 \
                --force
            '';
          };
          mkExeWithRuntime = name: runtimeInputs:
            let runtimePath = pkgs.lib.makeBinPath runtimeInputs;
            in
            pkgs.symlinkJoin {
              name = "${name}-${packageVersion}";
              version = packageVersion;
              paths = [ components.exes.${name} ] ++ runtimeInputs;
              nativeBuildInputs = [ pkgs.makeWrapper ];
              postBuild = pkgs.lib.optionalString (runtimePath != "") ''
                wrapProgram "$out/bin/${name}" \
                  --prefix PATH : "${runtimePath}"
              '';
              meta.mainProgram = name;
            };
          mkExe = name: mkExeWithRuntime name [ ];
          # Apache Jena's `arq`/`shacl` wrappers locate the JVM
          # via `which java`, so a JDK and `which` must ride along
          # with jena and the cq-rdf emitter wherever the RDF
          # layer shells out (wrapped exes and the unit check).
          rdfRuntimeInputs =
            [ pkgs.apache-jena cqRdf pkgs.jdk pkgs.which ];
          amaru-treasury-tx =
            mkExeWithRuntime "amaru-treasury-tx" rdfRuntimeInputs;
          # The Linux release files carry one Java without module files
          # (jmods), which the shared packaging refuses, and Jena built
          # on that same Java so that no second one comes with it.
          packagedJava = (pkgs.jre_minimal.override {
            jdk = pkgs.jdk;
            modules = [ "ALL-MODULE-PATH" ];
          }).overrideAttrs (old: {
            # one of the modules (jdk.jpackage) has the full JDK's path
            # written in its classes
            nativeBuildInputs = old.nativeBuildInputs
              ++ [ pkgs.removeReferencesTo ];
            postFixup = (old.postFixup or "") + ''
              find "$out" -type f -exec remove-references-to -t ${pkgs.jdk} {} +
            '';
            disallowedReferences = [ pkgs.jdk ];
          });
          amaru-treasury-tx-packaged = mkExeWithRuntime "amaru-treasury-tx" [
            (pkgs.apache-jena.override { jre = packagedJava; })
            cqRdf
            packagedJava
            pkgs.which
          ];
          amaru-treasury-tx-api =
            mkExeWithRuntime "amaru-treasury-tx-api" rdfRuntimeInputs;
          amaru-treasury-intent-schema =
            mkExe "amaru-treasury-intent-schema";
          swap-probe = mkExe "swap-probe";
          capture-swap-context = mkExe "capture-swap-context";
          sourceRevision = self.shortRev or (self.dirtyShortRev or "dirty");
          devArtifactVersion = "${packageVersion}-${sourceRevision}";
          mkDarwinHomebrewBundle =
            inputs.dev-assets.lib.mkDarwinHomebrewBundle { inherit pkgs; };
          darwinExecutables = {
            inherit amaru-treasury-tx swap-probe capture-swap-context;
          };
          darwinExecutableNames = [
            "amaru-treasury-tx"
            "swap-probe"
            "capture-swap-context"
          ];
          darwinFormulaTest = ''
            assert_predicate bin/"swap-probe", :executable?
            system "#{bin}/amaru-treasury-tx", "--help"
            system "#{bin}/capture-swap-context", "--help"
            system "#{bin}/amaru-treasury-tx", "swap-wizard", "--help"
            system "#{bin}/amaru-treasury-tx", "withdraw-wizard", "--help"
          '';
          mkAmaruDarwinHomebrewBundle = args:
            mkDarwinHomebrewBundle ({
              pname = "amaru-treasury-tx";
              version = packageVersion;
              owner = "lambdasistemi";
              desc =
                "Build unsigned Amaru treasury transactions (disburse, swap, withdraw)";
              homepage = "https://github.com/lambdasistemi/amaru-treasury-tx";
              formulaClass = "AmaruTreasuryTx";
              executables = darwinExecutables;
              executableNames = darwinExecutableNames;
              formulaTest = darwinFormulaTest;
              smokeCommands = [ "amaru-treasury-tx --help >/dev/null" ];
            } // args);
          darwinReleasePackages = pkgs.lib.optionalAttrs
            pkgs.stdenv.isDarwin
            {
              darwin-release-artifacts = mkAmaruDarwinHomebrewBundle { };
              darwin-dev-homebrew-artifacts = mkAmaruDarwinHomebrewBundle {
                artifactVersion = devArtifactVersion;
                releaseTag = "dev-homebrew";
                formulaName = "amaru-treasury-tx-dev";
                formulaClass = "AmaruTreasuryTxDev";
                formulaVersion = devArtifactVersion;
                formulaExtraLines =
                  "\n  conflicts_with \"amaru-treasury-tx\", because: \"both install the same command-line tools\"";
              };
            };
          mkLinuxRelease = args:
            import ./nix/linux-release.nix ({
              inherit pkgs system packageVersion;
              inherit (inputs) bundlers dev-assets;
              package = amaru-treasury-tx-packaged;
            } // args);
          linuxReleasePackages = pkgs.lib.optionalAttrs
            pkgs.stdenv.isLinux
            (let release = mkLinuxRelease { };
            in {
              linux-release-artifacts = release;
              linux-dev-release-artifacts =
                mkLinuxRelease { artifactVersion = devArtifactVersion; };
              linux-artifact-smoke = import ./nix/linux-artifact-smoke.nix {
                inherit pkgs system;
                inherit (inputs) dev-assets;
                upgradeProbe = release.upgradeProbe;
              };
            });
        in {
          packages = {
            default = amaru-treasury-tx;
            inherit
              amaru-treasury-tx
              amaru-treasury-tx-api
              amaru-treasury-intent-schema
              swap-probe
              capture-swap-context
              frontend
              image
              ;
          } // darwinReleasePackages // linuxReleasePackages;
          # Drop the internal `scripts` attr (raw text bodies
          # shared with apps.nix) before exposing checks to the
          # flake — `nix flake check` would otherwise try to
          # build it as a derivation.
          checks = builtins.removeAttrs checks [ "apps" ];
          apps = checkApps // {
            default = {
              type = "app";
              program =
                "${amaru-treasury-tx}/bin/amaru-treasury-tx";
            };
          } // pkgs.lib.optionalAttrs pkgs.stdenv.isLinux {
            linux-artifact-smoke = {
              type = "app";
              program =
                "${linuxReleasePackages.linux-artifact-smoke}/bin/linux-artifact-smoke";
            };
            treasury-swap-via-coordinator-smoke = {
              type = "app";
              program = pkgs.lib.getExe treasuryCoordinatorSmoke;
            };
            bundle-devnet-smoke = {
              type = "app";
              program = pkgs.lib.getExe bundleDevnetSmoke;
            };
          };
          devShells.default = project.shell.overrideAttrs (old: {
            buildInputs =
              (old.buildInputs or [ ]) ++ rdfRuntimeInputs;
          });
        };
    };
}
