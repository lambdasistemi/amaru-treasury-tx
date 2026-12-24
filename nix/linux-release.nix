# The AppImage, the DEB and the RPM of one executable, from the shared
# packaging: the DEB and the RPM install the whole closure under
# /opt/amaru-treasury-tx, writable by root alone.
{ pkgs
, system
, packageVersion
, artifactVersion ? packageVersion
, package
, bundlers
, dev-assets
}:

# Wrap the executable so it carries a CA store inside its own closure.
#
# The Haskell `tls`/`x509-system` reads the host's `/etc/ssl/certs`
# directly. On NixOS that directory only contains `ca-bundle.crt`
# (no per-CA `.pem` files), so an AppImage run there sees an empty
# trust store and `swap-wizard --price-source` fails with
# `UnknownCa`. Exporting `SSL_CERT_FILE` / `SYSTEM_CERTIFICATE_PATH`
# from the dev shell already fixes the source build; the wrapper
# brings the same defaults to every release artifact.
#
# `--set-default` means an operator who already has a working
# `SSL_CERT_FILE` exported keeps it; the wrapper only fills in the
# fallback when the env is unset.
let
  packageWithCa = pkgs.symlinkJoin {
    name = "amaru-treasury-tx-${packageVersion}-with-ca";
    paths = [ package ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      for prog in $out/bin/*; do
        if [ -L "$prog" ]; then
          target=$(readlink -f "$prog")
          rm "$prog"
          makeWrapper "$target" "$prog" \
            --set-default SSL_CERT_FILE \
              ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt \
            --set-default SYSTEM_CERTIFICATE_PATH \
              ${pkgs.cacert}/etc/ssl/certs
        fi
      done
    '';
    meta.mainProgram = "amaru-treasury-tx";
  };

  bundleAt = version:
    dev-assets.lib.mkLinuxBundle {
      inherit pkgs system bundlers;
      executableName = "amaru-treasury-tx";
      version = packageVersion;
      artifactVersion = version;
      package = packageWithCa;
    };
  bundle = bundleAt artifactVersion;
  base = "amaru-treasury-tx-${artifactVersion}-${system}";

  # The same files under the version of a next release, for the upgrade
  # check: a build of the current version does not sort above the files
  # already published for it.
  nextVersion = pkgs.lib.concatStringsSep "." (pkgs.lib.imap0
    (i: part: if i == 2 then toString (pkgs.lib.toInt part + 1) else part)
    (pkgs.lib.splitString "." packageVersion));
in
pkgs.runCommand
  "${base}-artifacts"
  {
    nativeBuildInputs = [ pkgs.coreutils ];
    passthru = {
      inherit (bundle) appImage deb rpm;
      inherit packageWithCa;
      upgradeProbe = bundleAt nextVersion;
    };
  } ''
  mkdir -p "$out"

  cp ${bundle}/${base}.{AppImage,deb,rpm} "$out/"
  cp "$out/${base}.AppImage" "$out/amaru-treasury-tx.AppImage"

  (cd "$out" && sha256sum * > SHA256SUMS)
''
