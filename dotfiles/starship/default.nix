{ config, lib, ... }:

{
  options.apps.starship.enable = lib.mkEnableOption "starship prompt config";

  config = lib.mkIf config.apps.starship.enable {
    dotfiles.links = {
      ".config/starship.toml" = "starship/starship.toml";
    };
  };
}
