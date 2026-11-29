{ config, lib, ... }:

{
  options.apps.aldente.enable = lib.mkEnableOption "AlDente preferences";

  config = lib.mkIf config.apps.aldente.enable {
    system.defaults.CustomUserPreferences."com.apphousekitchen.aldente-pro" = {
      menuBarIconStyle = 2;
      heatProtectMode = true;
      magsafeControl = 1;
    };
  };
}
