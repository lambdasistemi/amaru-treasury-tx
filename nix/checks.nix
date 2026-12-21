{ pkgs, src, components, lintPkgs ? pkgs
, treasuryMetadata, recentTxs, buildIdentity, frontend, image
, cwt, rdfRuntimeInputs ? [ ] }:
# Each verification step is built as a single
# `writeShellApplication` app, then exposed twice:
#
#   * `flake.checks.<sys>.<name>` — a `runCommand` that
#     **invokes** the app inside the nix sandbox, so
#     `nix flake check` and `nix build .#checks.<sys>.<name>`
#     execute the script under the same strict PATH that
#     `nix run` uses;
#   * `flake.apps.<sys>.<name>` — the app directly (re-exported
#     via `apps`), so `nix run .#<name>` runs the same bytes
#     (and the same PATH) that the check just verified.
#
# Inlining the script body into a `runCommand` instead would
# pull in `stdenv` defaults (coreutils, diffutils, etc.) that
# are NOT available to `writeShellApplication`'s strict PATH —
# the check would pass while CI's `nix run` would 127 on a
# missing tool. Always invoke the app.
let
  scripts = {
    build = {
      runtimeInputs = [ ];
      text = ''
        test -e ${components.library}
        test -e ${components.exes.amaru-treasury-tx}
        test -e ${components.exes.amaru-treasury-intent-schema}
        echo "build outputs realized"
      '';
    };

    # #239 T001 — Asserts that the metadata baked into the
    # deployed image at build time matches the expected
    # sha256. Lives here so a flake-input bump that changes
    # the bytes fails `nix flake check` loudly and prompts
    # an explicit `pinnedSha256` update in nix/metadata.nix.
    metadata-pin = {
      runtimeInputs = [ pkgs.coreutils ];
      text = ''
        observed=$(sha256sum '${treasuryMetadata.metadataFile}' \
          | cut -d' ' -f1)
        expected='${treasuryMetadata.pinnedSha256}'
        if [ "$observed" != "$expected" ]; then
          printf 'metadata-pin: sha256 mismatch\n' >&2
          printf '  observed: %s\n' "$observed" >&2
          printf '  expected: %s\n' "$expected" >&2
          printf 'Bump nix/metadata.nix: pinnedSha256 to match.\n' \
            >&2
          exit 1
        fi
        printf 'metadata-pin: OK (sha256=%s)\n' "$observed"
      '';
    };

    # #239 T003 — Asserts the build-identity JSON carries
    # the five required fields, the sha256 hex shape holds,
    # the recent-txs count equals the manifest's, and the
    # metadata sha256 matches the value in nix/metadata.nix
    # so a flake-input bump always touches both.
    build-identity = {
      runtimeInputs = [ pkgs.jq pkgs.coreutils ];
      text = ''
        f='${buildIdentity}/build-identity.json'
        m='${recentTxs}/recent-txs.json'

        # Shape (all keys present, correct types).
        if ! jq -e '
          (.biBuildTime|type)       == "string" and
          (.biGitCommit|type)       == "string" and
          (.biMetadataSha256|test("^[0-9a-f]{64}$")) and
          (.biMetadataSource|type)  == "string" and
          (.biRecentTxsCount|type)  == "number"
        ' "$f" > /dev/null; then
          echo "build-identity: shape mismatch" >&2
          jq . "$f" >&2
          exit 1
        fi

        # Cross-checks against the rest of the slice.
        observed_sha=$(jq -r '.biMetadataSha256' "$f")
        expected_sha='${treasuryMetadata.pinnedSha256}'
        if [ "$observed_sha" != "$expected_sha" ]; then
          echo "build-identity: metadata sha drift" >&2
          echo "  identity says: $observed_sha" >&2
          echo "  pin says:      $expected_sha" >&2
          exit 1
        fi

        observed_count=$(jq '.biRecentTxsCount' "$f")
        expected_count=$(jq '.rtmEntries | length' "$m")
        if [ "$observed_count" != "$expected_count" ]; then
          echo "build-identity: recentTxsCount drift" >&2
          echo "  identity says: $observed_count" >&2
          echo "  manifest:      $expected_count" >&2
          exit 1
        fi

        printf 'build-identity: OK\n'
        jq -c . "$f"
      '';
    };

    # #239 T012 — Asserts the Halogen frontend bundle builds
    # reproducibly and emits the two files the image expects.
    frontend-bundle = {
      runtimeInputs = [ pkgs.coreutils ];
      text = ''
        test -e '${frontend}/index.html'
        test -e '${frontend}/index.js'
        size=$(stat -c %s '${frontend}/index.js')
        if [ "$size" -lt 10000 ]; then
          echo "frontend-bundle: index.js suspiciously small ($size bytes)" >&2
          exit 1
        fi
        printf 'frontend-bundle: OK (index.js=%s bytes)\n' "$size"
      '';
    };

    # #239 T002 — Asserts the build-time recent-txs manifest
    # parses as JSON, surfaces at most 10 entries, each entry
    # has all four required fields, every txid is 64 hex
    # chars, the scope is one of the registered values, and
    # the list is sorted by submitted_at descending.
    recent-txs-manifest = {
      runtimeInputs = [ pkgs.jq pkgs.coreutils ];
      text = ''
        m='${recentTxs}/recent-txs.json'

        # Valid JSON envelope.
        count=$(jq '.rtmEntries | length' "$m")
        if [ "$count" -gt 10 ]; then
          echo "recent-txs-manifest: too many entries ($count)" >&2
          exit 1
        fi

        # Every entry shape.
        bad=$(jq -r '
          .rtmEntries[] |
          select(
            (.rteScope|type) != "string" or
            (.rteTxid|test("^[0-9a-f]{64}$")|not) or
            (.rteSubmittedAt|type) != "string" or
            (.rteCardanoscanUrl|test("^https://cardanoscan.io/transaction/[0-9a-f]{64}$")|not) or
            ([.rteScope] | inside(["core_development","ops_and_use_cases","network_compliance","middleware","contingency"]) | not)
          ) |
          .rteTxid
        ' "$m")
        if [ -n "$bad" ]; then
          echo "recent-txs-manifest: malformed entries:" >&2
          printf '  %s\n' "$bad" >&2
          exit 1
        fi

        # Descending submitted_at order.
        if [ "$count" -gt 1 ]; then
          if ! jq -e '
            .rtmEntries
            | map(.rteSubmittedAt)
            | . == (sort | reverse)
          ' "$m" > /dev/null; then
            echo "recent-txs-manifest: not sorted desc" >&2
            jq '.rtmEntries | map(.rteSubmittedAt)' "$m" >&2
            exit 1
          fi
        fi

        printf 'recent-txs-manifest: OK (%d entries)\n' "$count"
      '';
    };

    schema = {
      runtimeInputs = [
        components.exes.amaru-treasury-intent-schema
        pkgs.diffutils
        pkgs.coreutils
      ];
      text = ''
        tmp="$(mktemp)"
        trap 'rm -f "$tmp"' EXIT
        amaru-treasury-intent-schema > "$tmp"
        diff -u ${src}/docs/assets/intent-schema.json "$tmp"
      '';
    };

    # #474 — Book drift check. Regenerate the published overlay
    # book from the vendored canonical journal metadata
    # (`journal/2026/metadata.json` — upstream verbatim, provenance
    # in `journal/README.md`) and diff it against the committed,
    # published asset. Fails closed if the two diverge, so a
    # metadata edit or a `book-export` change can never leave the
    # published book (`docs/assets/amaru-treasury-book.ttl`) stale.
    book = {
      runtimeInputs = [
        components.exes.amaru-treasury-tx
        pkgs.diffutils
        pkgs.coreutils
      ];
      text = ''
        tmp="$(mktemp)"
        trap 'rm -f "$tmp"' EXIT
        amaru-treasury-tx book-export \
          --metadata ${src}/journal/2026/metadata.json > "$tmp"
        diff -u ${src}/docs/assets/amaru-treasury-book.ttl "$tmp"
      '';
    };

    unit = {
      # The history RDF tests shell out to Apache Jena (`arq`,
      # `shacl`) and the `cq-rdf` emitter, so the hermetic check
      # needs them on PATH. Keep this in sync with the dev
      # shell so local `nix develop -c just unit` runs the same
      # RDF/Jena-backed specs as CI.
      runtimeInputs = [ components.tests.unit-tests ] ++ rdfRuntimeInputs;
      # No `exec` — the check derivation needs the script to
      # return so the wrapping `runCommand` can `touch $out`.
      text = ''
        unit-tests
      '';
    };

    golden = {
      runtimeInputs = [ components.tests.golden-tests ];
      text = ''
        golden-tests
      '';
    };

    # #528 — the bundles `tx-build --bundle` writes are read by the
    # real `cwt bundle check` (cardano-wallet-tools, pinned in
    # flake.nix). The golden specs write each bundle they produce to
    # BUNDLE_OUT_DIR; this check hands every file to cwt and then
    # proves cwt can refuse: a bundle with a required signer removed,
    # and one whose identity is not the hash of its body, must fail.
    bundle-cwt = {
      runtimeInputs = [
        components.tests.golden-tests
        cwt
        pkgs.jq
        pkgs.coreutils
      ];
      text = ''
        work="$(mktemp -d)"
        export HOME="$work/home"
        mkdir -p "$HOME"
        export BUNDLE_OUT_DIR="$work/bundles"
        mkdir -p "$BUNDLE_OUT_DIR"

        golden-tests --match "bundle goldens"

        n=0
        for f in "$BUNDLE_OUT_DIR"/*.bundle.json; do
          printf 'bundle-cwt: %s: ' "$(basename "$f")"
          cwt bundle check "$f"
          n=$((n + 1))
        done
        # Not vacuous: the ADA disburse, the swap and the epic fixture.
        if [ "$n" -lt 3 ]; then
          printf 'bundle-cwt: only %s bundles written, expected at least 3\n' "$n" >&2
          exit 1
        fi

        epic="$BUNDLE_OUT_DIR/epic-v2.bundle.json"
        got="$(cwt bundle check "$epic")"
        want='ok: transactions=1 signers=3 networkMagic=764824073'
        if [ "$got" != "$want" ]; then
          printf 'bundle-cwt: epic fixture: got "%s", want "%s"\n' "$got" "$want" >&2
          exit 1
        fi
        if [ "$(jq .version "$epic")" != 2 ]; then
          printf 'bundle-cwt: epic fixture is not version 2\n' >&2
          exit 1
        fi

        # Negative controls, one per bundle written: cwt must refuse a
        # bundle that lost a required signer (the first signer is a
        # required one) and one whose identity is not its body hash.
        for f in "$BUNDLE_OUT_DIR"/*.bundle.json; do
          bad="$work/bad.json"
          jq 'del(.signers[0])' "$f" > "$bad"
          if cwt bundle check "$bad" 2> "$work/err"; then
            printf 'bundle-cwt: %s without its first signer was accepted\n' "$f" >&2
            exit 1
          fi
          grep -q '^signers:' "$work/err"
          jq '.transactions[0].identity = "0000000000000000000000000000000000000000000000000000000000000000"' "$f" > "$bad"
          if cwt bundle check "$bad" 2> "$work/err"; then
            printf 'bundle-cwt: %s with a wrong identity was accepted\n' "$f" >&2
            exit 1
          fi
          grep -q '^identity:' "$work/err"
        done
        printf 'bundle-cwt: OK (%s bundles, negative controls refused)\n' "$n"
      '';
    };

    lint = {
      runtimeInputs =
        (with lintPkgs.haskellPackages; [ cabal-fmt fourmolu hlint ])
        # `writeShellApplication` restricts PATH to
        # `runtimeInputs`; pull `diff` and `find` in
        # explicitly so the lint script doesn't 127.
        ++ [ pkgs.diffutils pkgs.findutils ];
      text = ''
        # `cabal-fmt -c` only writes "error: ... not formatted"
        # to stderr and may exit 0 on some versions; diff gives
        # us a strict, version-independent failure signal.
        diff -u amaru-treasury-tx.cabal \
          <(cabal-fmt amaru-treasury-tx.cabal)
        find . -type f -name '*.hs' \
          -not -path '*/dist-newstyle/*' \
          -exec fourmolu -m check {} +
        find . -type f -name '*.hs' \
          -not -path '*/dist-newstyle/*' \
          -exec hlint {} +
      '';
    };

    smoke = {
      runtimeInputs = [
        components.exes.amaru-treasury-tx
        components.tests.unit-tests
        components.tests.golden-tests
        pkgs.coreutils
        pkgs.diffutils
        pkgs.expect
        pkgs.gnugrep
        pkgs.gnused
      ] ++ pkgs.lib.optionals pkgs.stdenv.isLinux [
        pkgs.util-linux
      ];
      text = ''
        # ---- swap-wizard signer UX (carried over from feature 002) ----
        unit-tests \
          --match "infers the scope owner and appends extra signer scopes"

        help_text="$(amaru-treasury-tx swap-wizard --help)"
        printf '%s\n' "$help_text"

        grep -F -- '[--extra-signer|--signer SCOPE|HEX]' \
          <<<"$help_text" >/dev/null
        grep -F -- '--extra-signer,--signer SCOPE|HEX' \
          <<<"$help_text" >/dev/null

        # ---- tx-build-pipe (feature 005 T026) ----------------------
        # Both subcommands are wired and snappy (< 10 s startup,
        # carrying feature 004 SC-002 forward), the unified
        # intent JSON round-trips through the parser, and the
        # SC-004 byte-identity gate still holds.

        wizard_start=$(date +%s)
        wizard_help="$(amaru-treasury-tx swap-wizard --help)"
        wizard_elapsed=$(( $(date +%s) - wizard_start ))

        for needle in \
          '--metadata PATH' \
          '--scope NAME' \
          '--usdm USDM' \
          '--validity-hours HOURS' \
          '--extra-signer,--signer SCOPE|HEX'
        do
          if ! grep -F -- "$needle" >/dev/null <<<"$wizard_help"; then
            printf 'smoke: missing wizard flag: %s\n' "$needle" >&2
            exit 1
          fi
        done

        build_start=$(date +%s)
        build_help="$(amaru-treasury-tx tx-build --help)"
        build_elapsed=$(( $(date +%s) - build_start ))

        for needle in \
          '--intent' \
          '--out' \
          '--log' \
          '--report'
        do
          if ! grep -F -- "$needle" >/dev/null <<<"$build_help"; then
            printf 'smoke: missing tx-build flag: %s\n' "$needle" >&2
            exit 1
          fi
        done

        render_start=$(date +%s)
        render_help="$(amaru-treasury-tx report-render --help)"
        render_elapsed=$(( $(date +%s) - render_start ))

        for needle in \
          '--in PATH' \
          '--out PATH' \
          '--metadata PATH' \
          'Render a tx-build report envelope as Markdown'
        do
          if ! grep -F -- "$needle" >/dev/null <<<"$render_help"; then
            printf 'smoke: missing report-render help text: %s\n' "$needle" >&2
            exit 1
          fi
        done

        withdraw_start=$(date +%s)
        withdraw_help="$(amaru-treasury-tx withdraw-wizard --help)"
        withdraw_elapsed=$(( $(date +%s) - withdraw_start ))

        for needle in \
          '--wallet-addr BECH32' \
          '--metadata PATH' \
          '--scope NAME' \
          '--validity-hours HOURS' \
          'Produce a withdraw intent.json'
        do
          if ! grep -F -- "$needle" >/dev/null <<<"$withdraw_help"; then
            printf 'smoke: missing withdraw-wizard flag: %s\n' "$needle" >&2
            exit 1
          fi
        done

        for pair in "swap-wizard:$wizard_elapsed" "withdraw-wizard:$withdraw_elapsed" "tx-build:$build_elapsed" "report-render:$render_elapsed"; do
          name="''${pair%%:*}"
          secs="''${pair#*:}"
          if [[ "$secs" -gt 10 ]]; then
            printf 'smoke: SLOW %s --help (%ss > 10s)\n' \
              "$name" "$secs" >&2
            exit 1
          fi
        done

        # Parser round-trip + SC-004 byte-identity (golden CBOR).
        unit-tests --match "IntentJSON"
        golden-tests --match "swap golden"

        rendered_report="$(amaru-treasury-tx report-render < test/fixtures/swap/report.golden.json)"
        expected_report="$(< test/fixtures/swap/report.golden.md)"
        if [[ "$rendered_report" != "$expected_report" ]]; then
          printf 'smoke: report-render output differs from swap Markdown golden\n' >&2
          exit 1
        fi

        helper_tmp="$(mktemp -d)"
        trap 'rm -rf "$helper_tmp"' EXIT
        mock_exe="$helper_tmp/amaru-treasury-tx"
        cat > "$mock_exe" <<'EOF'
        #!/usr/bin/env sh
        set -eu

        cmd=$1
        shift
        case "$cmd" in
          tx-build)
            out_path=
            report_path=
            while [ "$#" -gt 0 ]; do
              case "$1" in
                --out)
                  out_path=$2
                  shift 2
                  ;;
                --report)
                  report_path=$2
                  shift 2
                  ;;
                --intent|--log)
                  shift 2
                  ;;
                *)
                  shift
                  ;;
              esac
            done
            test -n "$out_path"
            test -n "$report_path"
            printf '84a4\n' > "$out_path"
            cat test/fixtures/swap/report.golden.json > "$report_path"
            ;;
          report-render)
            exec amaru-treasury-tx report-render "$@"
            ;;
          *)
            printf 'mock amaru-treasury-tx: unexpected command %s\n' "$cmd" >&2
            exit 99
            ;;
        esac
EOF
        chmod +x "$mock_exe"

        helper_default="$helper_tmp/default"
        AMARU_TREASURY_TX="$mock_exe" \
          ${pkgs.bash}/bin/bash ${src}/scripts/ops/build-swop --out "$helper_default" \
          < test/fixtures/swap/intent.json
        test -s "$helper_default/swap.cbor.hex"
        diff -u test/fixtures/swap/report.golden.json "$helper_default/report.json"
        diff -u test/fixtures/swap/report.golden.md "$helper_default/report.md"

        helper_optout="$helper_tmp/no-markdown"
        mkdir -p "$helper_optout"
        printf 'stale\n' > "$helper_optout/report.md"
        AMARU_TREASURY_TX="$mock_exe" \
          ${pkgs.bash}/bin/bash ${src}/scripts/ops/build-swop --out "$helper_optout" --no-markdown \
          < test/fixtures/swap/intent.json
        test -s "$helper_optout/swap.cbor.hex"
        diff -u test/fixtures/swap/report.golden.json "$helper_optout/report.json"
        if [[ -e "$helper_optout/report.md" ]]; then
          printf 'smoke: build-swop --no-markdown left report.md behind\n' >&2
          exit 1
        fi

        for needle in \
          'pre-signing review artifact' \
          'top-level intent plus top-level result' \
          'treasury metadata, built-in constants, script-hash derivation, embedded intent, and unresolved fallback' \
          'scripts/ops/build-swop' \
          '--no-markdown'
        do
          if ! grep -F -- "$needle" docs/report-render.md >/dev/null; then
            printf 'smoke: docs/report-render.md missing text: %s\n' "$needle" >&2
            exit 1
          fi
        done

        grep -F -- 'no intermediate files' docs/quickstart.md >/dev/null
        grep -F -- 'tx-build --out /dev/null --report -' docs/quickstart.md >/dev/null
        grep -F -- 'result.tx-cbor' docs/quickstart.md >/dev/null
        grep -F -- 'swap-wizard' docs/swap.md >/dev/null
        grep -F -- 'tx-build --out /dev/null --report -' docs/swap.md >/dev/null

        AMARU_TREASURY_TX_EXE=amaru-treasury-tx \
          ${pkgs.bash}/bin/bash scripts/smoke/vault-witness
        AMARU_TREASURY_TX_EXE=amaru-treasury-tx \
          ${pkgs.bash}/bin/bash scripts/smoke/vault-witness-tty

        # ---- #226 envelope filters take --in / --out --------------
        # Every envelope command, over every oracle fixture, must
        # write the same bytes through --in/--out (together and
        # each alone) as through stdin/stdout.
        envelope_fixture="test/fixtures/106-cardano-cli-oracle"
        envelope_tmp="$helper_tmp/envelope-in-out"
        mkdir -p "$envelope_tmp"

        envelope_fail() {
          printf 'smoke: envelope --in/--out: %s\n' "$*" >&2
          exit 1
        }

        assert_envelope_io() {
          local command="$1"
          local input="$2"
          local case_dir
          case_dir="$envelope_tmp/$command.$(basename "$input")"
          mkdir -p "$case_dir"

          amaru-treasury-tx "$command" <"$input" >"$case_dir/reference"
          test -s "$case_dir/reference" \
            || envelope_fail "$command $input: empty stdin/stdout reference"

          amaru-treasury-tx "$command" \
            --in "$input" --out "$case_dir/both" >"$case_dir/both.stdout"
          cmp "$case_dir/reference" "$case_dir/both" \
            || envelope_fail "$command --in --out differs on $input"
          if [[ -s "$case_dir/both.stdout" ]]; then
            envelope_fail "$command --out also wrote stdout on $input"
          fi

          amaru-treasury-tx "$command" --in "$input" >"$case_dir/in-only"
          cmp "$case_dir/reference" "$case_dir/in-only" \
            || envelope_fail "$command --in alone differs on $input"

          printf 'stale bytes longer than any envelope output %0512d\n' 0 \
            >"$case_dir/out-only"
          amaru-treasury-tx "$command" --out "$case_dir/out-only" \
            <"$input" >"$case_dir/out-only.stdout"
          cmp "$case_dir/reference" "$case_dir/out-only" \
            || envelope_fail "$command --out alone differs on $input"
          if [[ -s "$case_dir/out-only.stdout" ]]; then
            envelope_fail "$command --out alone also wrote stdout on $input"
          fi
        }

        for command in envelope-tx envelope-witness envelope-signed-tx; do
          for raw in tx.body.cborHex tx.witness.cborHex tx.signed.cborHex; do
            assert_envelope_io "$command" "$envelope_fixture/$raw"
          done
        done
        for envelope in tx.body.json tx.witness.json tx.signed.json; do
          assert_envelope_io de-envelope "$envelope_fixture/$envelope"
        done

        # The stdin/stdout references above are the cardano-cli
        # oracle bytes, so the flag runs are bound to them too.
        for pair in \
          envelope-tx:tx.body \
          envelope-witness:tx.witness \
          envelope-signed-tx:tx.signed
        do
          command="''${pair%%:*}"
          stem="''${pair#*:}"
          cmp "$envelope_fixture/$stem.json" \
            "$envelope_tmp/$command.$stem.cborHex/both" \
            || envelope_fail "$command --out differs from oracle $stem.json"
          cat "$envelope_fixture/$stem.cborHex" \
            >"$envelope_tmp/$stem.cborHex.expected"
          printf '\n' >>"$envelope_tmp/$stem.cborHex.expected"
          cmp "$envelope_tmp/$stem.cborHex.expected" \
            "$envelope_tmp/de-envelope.$stem.json/both" \
            || envelope_fail "de-envelope --out differs from oracle $stem.cborHex"
        done

        # A rejected envelope keeps its diagnostic and exit 1 and
        # never creates or touches the --out file.
        stale="$envelope_fixture/tx.babbage.json"
        stale_dir="$envelope_tmp/stale"
        mkdir -p "$stale_dir"
        if amaru-treasury-tx de-envelope <"$stale" \
          >"$stale_dir/reference.stdout" 2>"$stale_dir/reference.stderr"; then
          envelope_fail "stale envelope unexpectedly succeeded on stdin"
        fi
        grep -F 'de-envelope: ' "$stale_dir/reference.stderr" >/dev/null \
          || envelope_fail "stale envelope stdin diagnostic missing"

        for mode in in-out stdin-out; do
          for preexisting in absent present; do
            target="$stale_dir/$mode.$preexisting.out"
            if [[ "$preexisting" == present ]]; then
              printf 'operator bytes that must survive\n' >"$target"
              cp "$target" "$target.before"
            fi
            set +e
            if [[ "$mode" == in-out ]]; then
              amaru-treasury-tx de-envelope --in "$stale" --out "$target" \
                >"$target.stdout" 2>"$target.stderr" </dev/null
            else
              amaru-treasury-tx de-envelope --out "$target" \
                <"$stale" >"$target.stdout" 2>"$target.stderr"
            fi
            status=$?
            set -e
            [[ "$status" -eq 1 ]] \
              || envelope_fail "de-envelope $mode exit $status, expected 1"
            cmp "$stale_dir/reference.stderr" "$target.stderr" \
              || envelope_fail "de-envelope $mode changed the diagnostic"
            if [[ -s "$target.stdout" ]]; then
              envelope_fail "de-envelope $mode failure wrote stdout"
            fi
            if [[ "$preexisting" == present ]]; then
              cmp "$target.before" "$target" \
                || envelope_fail "de-envelope $mode failure modified --out"
            elif [[ -e "$target" ]]; then
              envelope_fail "de-envelope $mode failure created --out"
            fi
          done
        done

        for command in envelope-tx envelope-witness envelope-signed-tx de-envelope; do
          envelope_help="$(amaru-treasury-tx "$command" --help)"
          for needle in '--in FILE' '--out FILE' 'stdin' 'stdout'; do
            grep -F -- "$needle" >/dev/null <<<"$envelope_help" \
              || envelope_fail "$command --help missing: $needle"
          done
        done

        for doc in \
          docs/swap.md \
          docs/quickstart.md \
          docs/index.md \
          README.md \
          skills/amaru-treasury-tx-operator/SKILL.md \
          skills/amaru-treasury-tx-operator/references/pipeline.md
        do
          # Commands shown across "\"-continued lines count as one.
          sed -e ':a' -e '/\\$/N' -e 's/\\\n/ /' -e 'ta' "$doc" \
            >"$envelope_tmp/doc.joined"
          for flag in '--in' '--out'; do
            grep -E -- "(envelope-(tx|witness|signed-tx)|de-envelope).*$flag\\b" \
              "$envelope_tmp/doc.joined" >/dev/null \
              || envelope_fail "$doc never shows an envelope command with $flag"
          done
        done

        printf 'smoke: OK (swap-wizard --help %ss, withdraw-wizard --help %ss, tx-build --help %ss, report-render --help %ss)\n' \
          "$wizard_elapsed" "$withdraw_elapsed" "$build_elapsed" "$render_elapsed"
      '';
    };

    # #242 T007/T008 — Asserts the dockerTools.streamLayeredImage
    # carries the embedded indexer's persistent volume mount
    # point and the matching `--indexer-db` Cmd flag.
    #
    # streamLayeredImage produces a small bash wrapper that
    # exec's a `stream` binary with a generated
    # `…-conf.json` describing the image config. The Volumes
    # object and Cmd array we want to assert on live in that
    # conf.json — not in the wrapper itself. We extract the
    # store path of the conf out of the wrapper, then grep
    # the conf for the two strings FR-013 / FR-014 require.
    #
    # The check is intentionally a substring assertion
    # rather than a full `docker inspect` — running a daemon
    # in the nix sandbox is too heavyweight, and the string
    # identity is what the spec requires.
    indexer-volume = {
      runtimeInputs = [ pkgs.gnugrep ];
      text = ''
        conf=$(grep -oE '/nix/store/[^ ]+-conf\.json' '${image}' \
          | head -n 1)
        if [ -z "$conf" ] || [ ! -e "$conf" ]; then
          echo \
            'indexer-volume: could not locate conf.json from streamLayeredImage wrapper' \
            >&2
          exit 1
        fi
        if ! grep -F -- \
          '/var/lib/amaru-treasury/indexer-rocksdb' \
          "$conf" > /dev/null; then
          echo \
            'indexer-volume: conf.json missing volume path /var/lib/amaru-treasury/indexer-rocksdb' \
            >&2
          exit 1
        fi
        if ! grep -F -- '--indexer-db' \
          "$conf" > /dev/null; then
          echo \
            'indexer-volume: conf.json missing --indexer-db Cmd flag' \
            >&2
          exit 1
        fi
        printf 'indexer-volume: OK (conf=%s)\n' "$conf"
      '';
    };

    vault-tty-smoke = {
      runtimeInputs = [
        components.exes.amaru-treasury-tx
        pkgs.bash
        pkgs.coreutils
        pkgs.diffutils
        pkgs.expect
        pkgs.gnugrep
        pkgs.gnused
      ] ++ pkgs.lib.optionals pkgs.stdenv.isLinux [
        pkgs.util-linux
      ];
      text = ''
        AMARU_TREASURY_TX_EXE=amaru-treasury-tx \
          ${pkgs.bash}/bin/bash scripts/smoke/vault-witness-tty
      '';
    };
  };

  # Build the writeShellApplication app once. Both the check
  # derivation and the `nix run` app point at this same
  # store path, so they share the same strict PATH (only
  # `runtimeInputs`, no `stdenv` leak) and any missing tool
  # surfaces in both.
  mkApp = name: { runtimeInputs, text }:
    pkgs.writeShellApplication { inherit name text runtimeInputs; };

  # Wrap the app in a `runCommand` so `nix flake check` and
  # `nix build .#checks.<sys>.<name>` actually invoke the
  # script under the strict PATH.
  mkCheck = name: spec:
    let
      app = mkApp name spec;
    in
    pkgs.runCommand name {
      nativeBuildInputs = [ pkgs.glibcLocales ];
      # Tests print non-ASCII (em-dashes etc.) and would
      # otherwise crash with `cannot encode character` in the
      # bare runCommand sandbox.
      LANG = "C.UTF-8";
      LC_ALL = "C.UTF-8";
    } ''
      set -euo pipefail
      # Run from the project root so test fixtures referenced
      # as `test/fixtures/...` resolve. `${src}` is the
      # read-only flake source in the store — checks that need
      # to write (`UPDATE_GOLDENS`) won't work here, but
      # byte-identity goldens do.
      cd ${src}
      ${pkgs.lib.getExe app}
      touch $out
    '';

  apps = builtins.mapAttrs mkApp scripts;
in
{
  # Sandboxed checks (nix flake check / nix build).
  build = mkCheck "build" scripts.build;
  build-identity = mkCheck "build-identity" scripts.build-identity;
  frontend-bundle =
    mkCheck "frontend-bundle" scripts.frontend-bundle;
  metadata-pin = mkCheck "metadata-pin" scripts.metadata-pin;
  recent-txs-manifest =
    mkCheck "recent-txs-manifest" scripts.recent-txs-manifest;
  schema = mkCheck "schema" scripts.schema;
  book = mkCheck "book" scripts.book;
  unit = mkCheck "unit" scripts.unit;
  golden = mkCheck "golden" scripts.golden;
  bundle-cwt = mkCheck "bundle-cwt" scripts.bundle-cwt;
  lint = mkCheck "lint" scripts.lint;
  smoke = mkCheck "smoke" scripts.smoke;
  indexer-volume = mkCheck "indexer-volume" scripts.indexer-volume;
  vault-tty-smoke = mkCheck "vault-tty-smoke" scripts.vault-tty-smoke;

  # The same writeShellApplication apps the checks invoke,
  # re-exported for `nix/apps.nix` to expose under
  # `flake.apps.<sys>.<name>`.
  inherit apps;
}
