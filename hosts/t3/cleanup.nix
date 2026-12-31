{ pkgs, ... }:

let
  home = "/home/bwees";

  agedPaths = pkgs.writeText "nightly-cleanup-aged-paths.conf" ''
    e ${home}/.cache/go-build - - - 6h
    e ${home}/.cache/magpie-go-build - - - 6h
    e /tmp/go-build* - - - 1d
    e /tmp/mise - - - 1d
    e /tmp/node-compile-cache - - - 1d
    e /var/tmp/buildah* - - - 1d
    e /var/lib/systemd/coredump - - - 1d
  '';

  pruneScratchpads = pkgs.writeShellApplication {
    name = "prune-scratchpads";
    runtimeInputs = with pkgs; [
      findutils
      git
      gnugrep
      lsof
    ];
    text = ''
      changed_recently() {
        [ -n "$(find "$1" -name .git -prune -o -newermt '3 days ago' -print -quit)" ]
      }

      has_unsaved_work() {
        local git_path unsaved
        while IFS= read -r -d "" git_path; do
          unsaved=$(
            cd "''${git_path%/.git}" &&
              git status --porcelain &&
              git stash list &&
              git log --oneline --branches HEAD --not --remotes
          ) || return 0
          [ -z "$unsaved" ] || return 0
        done < <(find "$1" -name .git -prune -print0)
        return 1
      }

      open_files=$(lsof -w -u "$UID" -F n)

      shopt -s nullglob
      for session in "/tmp/claude-$UID"/*/*/; do
        session=''${session%/}
        if changed_recently "$session" || grep -qF "$session" <<<"$open_files"; then
          continue
        fi
        if has_unsaved_work "$session"; then
          echo "kept unsaved work: $session"
          continue
        fi
        chmod -R u+w "$session"
        rm -rf "$session"
      done
    '';
  };
in
{
  systemd.services.nightly-cleanup = {
    description = "Delete old caches, images, scratchpads and core dumps";
    startAt = "*-*-* 03:00:00 America/Chicago";
    # Podman runs newuidmap from the distribution.
    path = [ "/usr" ];
    # Podman reads its state from the runtime directory of the user.
    environment.XDG_RUNTIME_DIR = "/run/user/1000";
    serviceConfig = {
      Type = "oneshot";
      User = "bwees";
      ExecStart = [
        "+/usr/bin/systemd-tmpfiles --clean ${agedPaths}"
        "${pruneScratchpads}/bin/prune-scratchpads"
        "/usr/bin/podman image prune --all --force --filter until=48h"
        "${pkgs.mise}/bin/mise prune --yes"
      ];
    };
  };
}
