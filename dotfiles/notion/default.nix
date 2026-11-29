{ config, lib, ... }:

{
  options.apps.notion.enable = lib.mkEnableOption "Notion icon";

  config = lib.mkIf config.apps.notion.enable {
    environment.customIcons = {
      enable = true;
      icons = [
        {
          path = "/Applications/Notion.app";
          icon = ./notion.icns;
        }
      ];
    };
  };
}
