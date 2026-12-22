{ config, inputs, lib, ... }:

{
  options.apps.agents.enable = lib.mkEnableOption "coding agent instructions and skills";

  config = lib.mkIf config.apps.agents.enable (
    import ./shared.nix {
      inherit inputs;
      dotfilesRoot = config.dotfiles.root;
    }
  );
}
