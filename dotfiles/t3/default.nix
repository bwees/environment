{ config, lib, ... }:

{
  options.apps.t3.enable = lib.mkEnableOption "T3 Code config";

  config = lib.mkIf config.apps.t3.enable {
    dotfiles.links = {
      ".t3/userdata/settings.json" = "t3/settings.json";
      ".t3/userdata/client-settings.json" = "t3/client-settings.json";
      ".t3/userdata/keybindings.json" = "t3/keybindings.json";
    };
  };
}
