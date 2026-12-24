# The shared Linux smoke, then this project's own checks of the release files
# (scripts/release/linux-artifact-smoke.sh). The shared release workflow runs
# this app before anything is attached to a release.
{ pkgs, system, dev-assets, upgradeProbe }:
let
  shared = dev-assets.lib.mkLinuxArtifactSmoke {
    inherit pkgs system;
    artifacts = [ "appimage" "deb" "rpm" ];
  };
in
pkgs.writeShellApplication {
  name = "linux-artifact-smoke";
  # docker and nix are the machine's own
  runtimeInputs = [ pkgs.coreutils pkgs.curl pkgs.dpkg pkgs.findutils pkgs.gnugrep ];
  text = ''
    export SHARED_SMOKE=${shared}/bin/linux-artifact-smoke
    export UPGRADE_PROBE=${upgradeProbe}
    export INSTALLED_CHECK=${../scripts/release/linux-installed-check.sh}
    export SYSTEM_SUFFIX=${system}
    exec bash ${../scripts/release/linux-artifact-smoke.sh} "$@"
  '';
}
