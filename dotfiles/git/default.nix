{ config, lib, ... }:

{
  options.apps.git.enable = lib.mkEnableOption "git config";

  config = lib.mkIf config.apps.git.enable {
    dotfiles.links = {
      ".config/git/config" = "git/config";
    };
  };
}
