#!/usr/bin/env bash
# Run by linux-artifact-smoke.sh inside a clean container.
#   appimage PROGRAM          the AppImage's tree is mounted at /nix
#   installed deb|rpm         installs /w/new and checks it
#   upgrade deb|rpm TOOL      installs /w/old, then /w/new over it
# A listing that fails stops the script: an empty result of a failed command is
# not an empty result.
set -euo pipefail
export LC_ALL=C

name=amaru-treasury-tx
bad=0
want() {
  local what=$1
  shift
  if "$@" >/tmp/last 2>&1; then
    echo "  holds: $what"
  else
    echo "  FAILS: $what"
    tail -n 5 /tmp/last
    bad=1
  fi
}

# runs PROGRAM STORE: the CA wrapper, the command help, Java and Jena. STORE is
# the folder the closure is under.
runs() {
  local program=$1 store=$2 variable bundle help inner path modules graph result seconds
  want "the program is a wrapper of the closure" grep -qE "^#! ?$store/.*bash" <(head -n 1 "$program")
  for variable in SSL_CERT_FILE SYSTEM_CERTIFICATE_PATH; do
    want "it sets $variable when unset" grep -qF "$variable=\${$variable-" "$program"
  done
  bundle=$(grep -F "SSL_CERT_FILE=\${SSL_CERT_FILE-" "$program" | grep -oE "$store/[^']*ca-bundle\.crt" | head -n 1)
  want "the CA bundle it names is there" test -s "$bundle"

  help=$(env -i HOME=/tmp "$program" --help)
  want "--help lists the commands" grep -qF swap-wizard <<<"$help"
  # quote sources need the help of these within ten seconds
  SECONDS=0
  help=$(env -i HOME=/tmp timeout 10 "$program" swap-wizard --help)
  want "swap-wizard --help has the signer option" grep -qF -- '--extra-signer,--signer SCOPE|HEX' <<<"$help"
  help=$(env -i HOME=/tmp timeout 10 "$program" withdraw-wizard --help)
  for seconds in '--wallet-addr BECH32' '--metadata PATH' '--scope NAME' '--validity-hours HOURS' \
    'Produce a withdraw intent.json'; do
    want "withdraw-wizard --help says $seconds" grep -qF -- "$seconds" <<<"$help"
  done
  want "tx-build --help answers" env -i HOME=/tmp timeout 10 "$program" tx-build --help
  echo "  command help took ${SECONDS}s"

  # the wrapper execs the one that puts Java, Jena and the RDF tools on the PATH
  inner=$(sed -nE 's/^exec (-a "\$0" )?"([^"]+)".*/\2/p' "$program" | tail -n 1)
  path=$(grep -ahoE "$store/[A-Za-z0-9+._-]+/bin" "$inner" | sort -u | tr '\n' ':')
  run() { env -i PATH="${path}/usr/bin:/bin" HOME=/tmp "$@"; }
  want "java is the closure's" grep -q "^$store/" <(run sh -c 'command -v java')
  want "shacl is the closure's" grep -q "^$store/" <(run sh -c 'command -v shacl')
  modules=$(run java --list-modules | wc -l)
  want "java runs with its modules ($modules)" test "$modules" -gt 1
  cat >/tmp/shapes.ttl <<'TTL'
@prefix sh: <http://www.w3.org/ns/shacl#> .
@prefix ex: <http://example.invalid/> .
ex:Shape a sh:NodeShape ; sh:targetClass ex:Thing ; sh:property [ sh:path ex:name ; sh:minCount 1 ] .
TTL
  printf '@prefix ex: <http://example.invalid/> .\nex:a a ex:Thing ; ex:name "a" .\n' >/tmp/true.ttl
  printf '@prefix ex: <http://example.invalid/> .\nex:a a ex:Thing .\n' >/tmp/false.ttl
  for graph in true false; do
    result=$(run shacl validate --shapes /tmp/shapes.ttl --data "/tmp/$graph.ttl")
    want "Jena's shacl says sh:conforms $graph" grep -qE "sh:conforms +$graph" <<<"$result"
  done
  # on its own line: a search that fails stops the script
  modules=$(find "$store" -name '*.jmod')
  want "no Java module file is shipped" test -z "$modules"
}

# walk TEST...: the entries of the system, apart from what the container and
# this check put there
walk() { find / -xdev \( -path /tmp -o -path /var/tmp -o -path /run -o -path /dev -o -path /proc -o -path /sys -o -path /w -o -path /check.sh \) -prune -o "$@" -print; }
open_entries() { walk ! -type l -perm /022 | sort >"$1"; }
record() { case $kind in deb) dpkg-query -W -f '${Version}' "$name" ;; rpm) rpm -q --qf '%{VERSION}-%{RELEASE}' "$name" ;; esac; }
files() { case $kind in deb) dpkg -L "$name" ;; rpm) rpm -ql "$name" ;; esac; }
# list OUT: the installed files and links, each with its folder resolved, so
# that /bin/x and /usr/bin/x are one; folders and the system's own links to
# folders are left out
list() {
  local p folder
  files >/tmp/listed
  while IFS= read -r p; do
    case $p in /*) ;; *) continue ;; esac
    if [ -d "$p" ]; then
      if [ ! -L "$p" ] || grep -qxF -- "$p" /tmp/system-links; then continue; fi
    fi
    folder=$(readlink -f "$(dirname "$p")")
    echo "$folder/$(basename "$p")"
  done </tmp/listed | sort -u >"$1"
  [ -s "$1" ] || { echo "  FAILS: the package lists no file"; exit 1; }
}
install() {
  case $tool in
    apt) cp "$1" /tmp/p.deb && apt-get install -y -q /tmp/p.deb ;;
    dpkg) dpkg -i "$1" ;;
    rpm) rpm -U --nosignature "$1" ;;
  esac
}

case $1 in
  appimage)
    runs "$2" /nix/store
    ;;
  installed)
    kind=$2 tool=rpm
    [ "$kind" = rpm ] || tool=dpkg
    new=(/w/new/*."$kind")
    want "it installs" install "${new[0]}"
    runs "$(readlink -f "/usr/bin/$name")" "/opt/$name"
    ;;
  upgrade)
    kind=$2 tool=$3
    old=(/w/old/*."$kind") new=(/w/new/*."$kind")
    open_entries /tmp/open-before
    walk -type l -xtype d >/tmp/system-links
    want "the old package installs" install "${old[0]}"
    was=$(record)
    list /tmp/old-files
    want "the new package installs over it ($tool)" install "${new[0]}"
    now=$(record)
    echo "  $was -> $now"
    want "the installed version changed" test "$now" != "$was"
    target=$(readlink -f "/usr/bin/$name")
    want "the program is the new one, under /opt" test "${target#"/opt/$name/"}" != "$target"
    want "it runs" grep -qF swap-wizard <(env -i HOME=/tmp "$name" --help)
    list /tmp/new-files
    comm -23 /tmp/old-files /tmp/new-files >/tmp/dropped
    : >/tmp/left
    while IFS= read -r p; do
      if [ -e "$p" ] || [ -L "$p" ]; then echo "$p" >>/tmp/left; fi
    done </tmp/dropped
    head -n 10 /tmp/left | sed 's/^/    left: /'
    want "the old files are gone" test ! -s /tmp/left
    : >/tmp/nix-files
    if [ -e /nix ]; then find /nix ! -type d >/tmp/nix-files; fi
    want "nothing is left under /nix" test ! -s /tmp/nix-files
    open_entries /tmp/open-now
    comm -13 /tmp/open-before /tmp/open-now >/tmp/added
    want "nothing writable by group or others is left" test ! -s /tmp/added
    ;;
  *)
    echo "unknown check: $1" >&2
    exit 2
    ;;
esac
exit "$bad"
