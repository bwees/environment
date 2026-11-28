{ config, ... }:

let
  home = config.users.users.${config.system.primaryUser}.home;
in
{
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
}
