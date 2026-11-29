{ config, lib, ... }:

{
  options.apps.mise.enable = lib.mkEnableOption "mise global config";

  config = lib.mkIf config.apps.mise.enable {
    dotfiles.links = {
      ".config/mise/config.toml" = "mise/config.toml";
    };
  };
}
