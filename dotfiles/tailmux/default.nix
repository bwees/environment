{ config, lib, ... }:

{
  options.apps.tailmux.enable = lib.mkEnableOption "tailmux config";

  config = lib.mkIf config.apps.tailmux.enable {
    dotfiles.links = {
      "/opt/homebrew/etc/tailmux/config.json" = "tailmux/config.json";
    };
  };
}
