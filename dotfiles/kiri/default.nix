{
  config,
  lib,
  pkgs,
  ...
}:

let
  user = config.system.primaryUser;
  home = config.users.users.${user}.home;
  kiri = "/Applications/Kiri.app/Contents/MacOS/kiri";
  daemonPlist = "${home}/Library/LaunchAgents/dev.kiri.daemon.plist";

  # `kiri setup` restarts the engine and stops running containers, so only run it once.
  setupKiri = pkgs.writeShellScript "setup-kiri" ''
    if [ -x ${kiri} ] && ! ${pkgs.docker}/bin/docker context inspect kiri >/dev/null 2>&1; then
      ${kiri} setup --use
    fi
  '';
in
{
  options.apps.kiri.enable = lib.mkEnableOption "Kiri setup and daemon config";

  config = lib.mkIf config.apps.kiri.enable {
    system.activationScripts.postActivation.text = ''
      echo "setting up Kiri..."
      su -l ${user} -c ${setupKiri} || echo "warning: Kiri setup failed"
    '';

    # Kiri has no setting for its ~/Kiri Finder mount; only this env var on the daemon turns it off.
    configMerges.${daemonPlist} = {
      settings.EnvironmentVariables.KIRI_NO_FINDER = "1";
      onChange = ''
        launchctl bootout "gui/$(id -u ${user})/dev.kiri.daemon" 2>/dev/null || true
        launchctl bootstrap "gui/$(id -u ${user})" "${daemonPlist}"
      '';
    };
  };
}
