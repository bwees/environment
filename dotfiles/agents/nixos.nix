inputs:
{ config, ... }:

let
  dotfilesRoot = "${inputs.self}/dotfiles";
  home = config.users.users.${config.programs.agents.user}.home;
in
{
  imports = [
    inputs.agents-flake.nixosModules.default
    (import ./shared.nix { inherit inputs dotfilesRoot; })
  ];

  # L+ replaces a real file that is already there.
  systemd.tmpfiles.rules = [
    "L+ ${home}/.claude/settings.json - - - - ${dotfilesRoot}/claude/settings.json"
  ];
}
