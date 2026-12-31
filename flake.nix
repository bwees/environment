{
  description = "bwees nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    darwin-custom-icons.url = "github:ryanccn/nix-darwin-custom-icons";
    darwin-login-items.url = "github:uncenter/nix-darwin-login-items";
    config-merges = {
      url = "github:bwees/nix-config-merges";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mattpocock-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };
    samber-golang-skills = {
      url = "github:samber/cc-skills-golang";
      flake = false;
    };
    vercel-skills = {
      url = "github:vercel-labs/skills";
      flake = false;
    };
    kube-wait = {
      url = "github:bwees/kube-wait";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agents-flake = {
      url = "github:bwees/agents-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agent-secrets = {
      url = "github:bwees/agent-secrets";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    progress-mcp = {
      url = "github:bwees/progress-mcp";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    system-manager = {
      url = "github:numtide/system-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      nix-homebrew,
      darwin-custom-icons,
      darwin-login-items,
      ...
    }:
    let
      inherit (self) outputs;
      libx = import ./lib { inherit inputs outputs; };
      agentsModule = nixpkgs.lib.modules.importApply ./modules/agents.nix { inherit inputs; };
    in
    {
      darwinConfigurations.laptop = libx.createDarwin { hostname = "laptop"; };

      packages.x86_64-linux.system-manager = inputs.system-manager.packages.x86_64-linux.default;

      systemConfigs.t3 = inputs.system-manager.lib.makeSystemConfig {
        specialArgs = { inherit inputs; };
        modules = [
          inputs.agent-secrets.nixosModules.default
          inputs.progress-mcp.nixosModules.default
          self.nixosModules.agents
          self.nixosModules.kube
          ./hosts/t3
        ];
      };

      darwinModules.agents.imports = [
        inputs.agents-flake.darwinModules.default
        agentsModule
      ];

      nixosModules.agents.imports = [
        inputs.agents-flake.nixosModules.default
        agentsModule
      ];

      nixosModules.kube = ./dotfiles/kube;
    };
}
