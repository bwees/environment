{ config, lib, ... }:

let
  home = config.users.users.${config.system.primaryUser}.home;
in
{
  options.apps.futoBackups.enable = lib.mkEnableOption "FUTO Backups settings";

  config = lib.mkIf config.apps.futoBackups.enable {
    configMerges."${home}/Library/Application Support/FUTO Backups/config.json" = {
      settings = {
        folders = [
          "${home}/Documents"
          "${home}/Developer"
        ];
        schedule = {
          kind = "daily";
          hour = 12;
          minute = 0;
        };
        conditions = {
          power = true;
          ethernet = true;
          externalDisplay = false;
          runAnywayAfterDays = 3;
        };
      };
    };
  };
}
