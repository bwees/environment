{ config, lib, ... }:

{
  options.apps.spotify.enable = lib.mkEnableOption "Spotify icon";

  config = lib.mkIf config.apps.spotify.enable {
    environment.customIcons = {
      enable = true;
      icons = [
        {
          path = "/Applications/Spotify.app";
          icon = ./spotify.icns;
        }
      ];
    };
  };
}
