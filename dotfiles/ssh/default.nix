{ config, lib, ... }:

{
  options.apps.ssh.enable = lib.mkEnableOption "ssh config";

  config = lib.mkIf config.apps.ssh.enable {
    dotfiles.links = {
      ".ssh/config" = "ssh/config";
    };
  };
}
