{ config, lib, ... }:

{
  options.apps.onePassword.enable = lib.mkEnableOption "1Password SSH agent config";

  config = lib.mkIf config.apps.onePassword.enable {
    dotfiles.links = {
      ".config/1Password/ssh/agent.toml" = "1password/agent.toml";
    };
  };
}
