{ inputs, ... }:

{
  createDarwin =
    {
      hostname,
      username ? "bwees",
      system ? "aarch64-darwin",
    }:
    let
      customConfPath = ./../hosts/${hostname};
      customConf =
        if builtins.pathExists (customConfPath + "/default.nix") then
          customConfPath + "/default.nix"
        else
          throw "Config not found: ${customConfPath}/default.nix";
    in
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = { inherit system inputs username; };
      modules = [
        inputs.nix-homebrew.darwinModules.nix-homebrew
        inputs.darwin-custom-icons.darwinModules.default
        inputs.darwin-login-items.darwinModules.default
        inputs.config-merges.darwinModules.default
        inputs.agent-secrets.darwinModules.default
        ../modules
        ../dotfiles
        inputs.self.darwinModules.agents
        customConf
      ];
    };
}
