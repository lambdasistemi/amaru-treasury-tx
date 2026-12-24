#!/usr/bin/env bash
# The Linux release files, before they are published. Takes the arguments of the
# shared smoke; run it as `nix run .#linux-artifact-smoke`, which needs docker.
#
#   - the shared smoke: the AppImage runs, the DEB and the RPM lead to a program
#   - the CA wrapper and the command help, from each of the three files
#   - Java and Jena run from each of the three files, and no Java module file
#     (jmod) is in any of them
#   - the upgrade over both sets of packages published for 0.2.22.0
set -euo pipefail

name=amaru-treasury-tx
# the packages first published for 0.2.22.0 are removed from the release; the
# tag builds them again
withdrawn=github:lambdasistemi/amaru-treasury-tx/47a3b884ab3e69e3e953085c05cf050433ed088e
published=https://github.com/lambdasistemi/amaru-treasury-tx/releases/download/v0.2.22.0
debian=debian@sha256:09afc6087a444deec19abd798c3329eb75ced50e45e37455e4fe638ef4bc84db
fedora=fedora:41

fail() {
  echo "linux-artifact-smoke: $*" >&2
  exit 1
}

artifacts_dir="" version="" usage_grep="" smoke_args=""
while [ "$#" -gt 0 ]; do
  case $1 in
    --artifacts-dir) artifacts_dir=$2; shift 2 ;;
    --artifact-version) version=$2; shift 2 ;;
    --executable-name) [ "$2" = "$name" ] || fail "no such program: $2"; shift 2 ;;
    --usage-grep) usage_grep=$2; shift 2 ;;
    --smoke-args) smoke_args=$2; shift 2 ;;
    *) fail "unknown option: $1" ;;
  esac
done
[ -n "$artifacts_dir" ] && [ -n "$version" ] ||
  fail "usage: --artifacts-dir DIR --artifact-version VERSION"
command -v docker >/dev/null || fail "needs docker: the DEB and the RPM run only installed"
command -v nix >/dev/null || fail "needs nix: the withdrawn packages are built from their tag"

artifacts_dir=$(cd "$artifacts_dir" && pwd)
base=$name-$version-$SYSTEM_SUFFIX
work=$(mktemp -d)
# no set-group-ID bit is inherited by what is unpacked here
chmod g-s "$work"
trap 'chmod -R u+w "$work"; rm -rf "$work"' EXIT

(cd "$artifacts_dir" && sha256sum --quiet --check --strict SHA256SUMS)
cmp "$artifacts_dir/$base.AppImage" "$artifacts_dir/$name.AppImage" ||
  fail "$name.AppImage is not the versioned AppImage"

# the shared smoke refuses the second name of the AppImage
mkdir "$work/shared" "$work/appimage" "$work/new" "$work/next" "$work/withdrawn" "$work/published"
cp "$artifacts_dir/$base".{AppImage,deb,rpm} "$work/shared/"
"$SHARED_SMOKE" --artifacts-dir "$work/shared" --artifact-version "$version" \
  --executable-name "$name" --usage-grep "$usage_grep" --smoke-args "$smoke_args"

cp "$INSTALLED_CHECK" "$work/check.sh"
# in_container IMAGE MOUNTS... -- ARGUMENTS...: the check in a clean container
# without a network
in_container() {
  local image=$1
  local -a mounts=()
  shift
  while [ "$1" != -- ]; do
    mounts+=(-v "$1")
    shift
  done
  shift
  echo "--- ${image%@*}: $*"
  docker run --rm --network none -v "$work/check.sh:/check.sh:ro" "${mounts[@]}" \
    "$image" bash /check.sh "$@"
}

# the AppImage's tree, at the paths the AppImage itself gives it
cp "$work/shared/$base.AppImage" "$work/appimage/run.AppImage"
chmod +x "$work/appimage/run.AppImage"
(cd "$work/appimage" && ./run.AppImage --appimage-extract >/dev/null)
entrypoint=$(readlink "$work/appimage/squashfs-root/entrypoint")
in_container "$debian" "$work/appimage/squashfs-root/nix:/nix:ro" -- appimage "$entrypoint"

cp "$work/shared/$base".{deb,rpm} "$work/new/"
in_container "$debian" "$work/new:/w/new:ro" -- installed deb
in_container "$fedora" "$work/new:/w/new:ro" -- installed rpm

# the two sets of packages published for 0.2.22.0
for kind in deb rpm; do
  curl -sSfL -o "$work/published/$name-0.2.22.0-$SYSTEM_SUFFIX.$kind" \
    "$published/$name-0.2.22.0-$SYSTEM_SUFFIX.$kind"
done
curl -sSfL -o "$work/published/SHA256SUMS" "$published/SHA256SUMS"
for kind in deb rpm; do
  line=$(grep -E "  $name-0\.2\.22\.0-$SYSTEM_SUFFIX\.$kind\$" "$work/published/SHA256SUMS") ||
    fail "SHA256SUMS does not list the published .$kind"
  (cd "$work/published" && sha256sum --quiet --check --strict <<<"$line")
done
built=$(nix build --no-link --print-out-paths --accept-flake-config \
  "$withdrawn#linux-release-artifacts")
cp "$built/$name-0.2.22.0-$SYSTEM_SUFFIX".{deb,rpm} "$work/withdrawn/"
cp "$UPGRADE_PROBE"/*.{deb,rpm} "$work/next/"

version_of() { dpkg-deb -f "$1"/*.deb Version; }
next=$(version_of "$work/next")
for old in withdrawn published; do
  was=$(version_of "$work/$old")
  echo "$old 0.2.22.0 is version $was; a next release is $next"
  dpkg --compare-versions "$next" gt "$was" || fail "$next does not sort above $was"
done
[[ $(version_of "$work/published") == *-2 ]] ||
  fail "the published DEB is not the second package revision of 0.2.22.0"

for old in withdrawn published; do
  mounts=("$work/$old:/w/old:ro" "$work/next:/w/new:ro")
  in_container "$debian" "${mounts[@]}" -- upgrade deb apt
  in_container "$debian" "${mounts[@]}" -- upgrade deb dpkg
  in_container "$fedora" "${mounts[@]}" -- upgrade rpm rpm
done
echo "linux-artifact-smoke: OK ($base)"
