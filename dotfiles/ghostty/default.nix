{ config, lib, ... }:

{
  options.apps.ghostty.enable = lib.mkEnableOption "Ghostty config and icon";

  config = lib.mkIf config.apps.ghostty.enable {
    dotfiles.links = {
      ".config/ghostty/config" = "ghostty/config";
      ".config/ghostty/themes" = "ghostty/themes";
    };

    environment.customIcons = {
      enable = true;
      icons = [
        {
          path = "/Applications/Ghostty.app";
          icon = ./ghostty.icns;
        }
      ];
    };
  };
}
