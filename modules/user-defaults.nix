{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.userDefaults;
  user = config.system.primaryUser;
  home = config.users.users.${user}.home;

  # usage: user-defaults-sync <capture|apply> <domain> <file> [ignored key...]
  sync = pkgs.writeShellScript "user-defaults-sync" ''
    set -euo pipefail

    mode=$1 domain=$2 file=$3
    shift 3

    plistBuddy=/usr/libexec/PlistBuddy
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT

    exportDomain() {
      /usr/bin/defaults read "$domain" >/dev/null 2>&1 || return 1
      /usr/bin/defaults export "$domain" "$tmp/current.plist"
      for key in "$@"; do
        "$plistBuddy" -c "Delete :\"$key\"" "$tmp/current.plist" >/dev/null 2>&1 || true
      done
      /usr/bin/plutil -convert xml1 "$tmp/current.plist"
    }

    case "$mode" in
      capture)
        exportDomain "$@" || exit 0
        if ! cmp -s "$tmp/current.plist" "$file"; then
          mkdir -p "$(dirname "$file")"
          cp "$tmp/current.plist" "$file"
        fi
        ;;
      apply)
        [ -f "$file" ] || exit 0
        if exportDomain "$@" && cmp -s "$tmp/current.plist" "$file"; then
          exit 0
        fi
        cp "$file" "$tmp/merged.plist"
        if /usr/bin/defaults read "$domain" >/dev/null 2>&1; then
          /usr/bin/defaults export "$domain" "$tmp/full.plist"
          "$plistBuddy" -c "Merge $tmp/full.plist" "$tmp/merged.plist" >/dev/null
        fi
        /usr/bin/defaults import "$domain" "$tmp/merged.plist"
        ;;
      *)
        echo "unknown mode $mode" >&2
        exit 1
        ;;
    esac
  '';

  syncArgs =
    mode: domain: domainCfg:
    lib.escapeShellArgs (
      [
        mode
        domain
        "${config.dotfiles.root}/${domainCfg.file}"
      ]
      ++ domainCfg.ignore
    );
in
{
  options.userDefaults = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule {
        options = {
          file = lib.mkOption {
            type = lib.types.str;
            description = "Plist inside `dotfiles.root` that mirrors the domain.";
          };

          ignore = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "Top-level keys left out of the file and never applied, such as window sizes or version markers.";
          };
        };
      }
    );
    default = { };
    description = ''
      Defaults domains kept in sync with a plist in the dotfiles checkout.
      Activation applies the file to the domain, and a launch agent writes app changes back to the file.
    '';
  };

  config = lib.mkIf (cfg != { }) {
    system.activationScripts.postActivation.text = ''
      echo "syncing user defaults..."
      ${lib.concatStrings (
        lib.mapAttrsToList (domain: domainCfg: ''
          su -l ${user} -c ${lib.escapeShellArg "${sync} ${syncArgs "apply" domain domainCfg}"} || echo "warning: applying ${domain} failed"
          su -l ${user} -c ${lib.escapeShellArg "${sync} ${syncArgs "capture" domain domainCfg}"} || echo "warning: capturing ${domain} failed"
        '') cfg
      )}
    '';

    launchd.user.agents = lib.mapAttrs' (
      domain: domainCfg:
      lib.nameValuePair "user-defaults-${domain}" {
        serviceConfig = {
          ProgramArguments = [
            "${sync}"
            "capture"
            domain
            "${config.dotfiles.root}/${domainCfg.file}"
          ]
          ++ domainCfg.ignore;
          WatchPaths = [ "${home}/Library/Preferences/${domain}.plist" ];
        };
      }
    ) cfg;
  };
}
