{ config, lib, ... }:

{
  options.apps.zsh.enable = lib.mkEnableOption "zsh config";

  config = lib.mkIf config.apps.zsh.enable {
    dotfiles.links = {
      ".zshrc" = "zsh/.zshrc";
    };
  };
}
