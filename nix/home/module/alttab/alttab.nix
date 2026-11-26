# Darwin-only (included only when isDarwin in index.nix).
#
# nixpkgs builds AltTab from source and ad-hoc signs it, so macOS ties the
# Screen Recording / Accessibility grants to the binary hash and silently drops
# them on every rebuild. After copyApps puts the app in ~/Applications, we
# re-sign it with a stable local identity: the designated requirement becomes
# "identifier com.lwouis.alt-tab-macos and certificate leaf = <cert>", which
# doesn't change across updates, so permissions persist.
#
# The identity is the self-signed "PureMac Dev" cert in the login keychain
# (referenced by SHA-1 so a rename doesn't break it).
{ config, pkgs, lib, ... }:
let
  signingIdentity = "2189A5CF523597BEF1655C54E40C8CB811EBDD53"; # "PureMac Dev"
  app = "${config.home.homeDirectory}/${config.targets.darwin.copyApps.directory}/AltTab.app";
in
{
  home.packages = [ pkgs.alt-tab-macos ];

  home.activation.resignAltTab = lib.hm.dag.entryAfter [ "copyApps" ] ''
    if [ -d "${app}" ]; then
      if run /usr/bin/codesign --force --deep --options runtime \
          --preserve-metadata=identifier,entitlements \
          --sign ${signingIdentity} "${app}"; then
        echo "re-signed AltTab.app with stable identity" >&2
      else
        warnEcho "could not re-sign AltTab.app; Screen Recording permission may reset"
      fi
    fi
  '';
}
