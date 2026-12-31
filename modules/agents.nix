{ inputs }:
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.apps.agents;

  # T3 Code names the profile after the hash of the provider instance ID.
  t3Profile = ".t3/userdata/providers/antigravity/${builtins.hashString "sha256" "antigravity"}";
in
{
  options.apps.agents = {
    enable = lib.mkEnableOption "coding agent instructions and skills";

    dotfilesRoot = lib.mkOption {
      type = lib.types.str;
      default = "${inputs.self}/dotfiles";
      defaultText = "dotfiles in this flake";
      description = "Directory that holds the instructions, skills and Claude settings. Set a live checkout to apply edits without a rebuild.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ inputs.kube-wait.packages.${pkgs.stdenv.hostPlatform.system}.default ];

    programs.agents = {
      enable = true;

      providers = {
        antigravity = {
          enable = true;
          hooks = "${cfg.dotfilesRoot}/antigravity/hooks.json";
          hooksTargets = [
            ".gemini/config/hooks.json"
            "${t3Profile}/config/hooks.json"
          ];
        };
        claude = {
          enable = true;
          settings = "${cfg.dotfilesRoot}/claude/settings.json";
        };
        codex = {
          enable = true;
          hooks = "${cfg.dotfilesRoot}/codex/hooks.json";
        };
        opencode.enable = true;
      };

      instructions = "${cfg.dotfilesRoot}/agents/AGENTS.md";

      skills.inputs = {
        mine = {
          path = "${cfg.dotfilesRoot}/skills";
          flatten = true;
        };
        matt = {
          path = inputs.mattpocock-skills;
          subdir = "skills";
          flatten = true;
          exclude = [ "pr" ];
        };
        golang = {
          path = inputs.samber-golang-skills;
          subdir = "skills";
          flatten = true;
        };
        vercel = {
          path = inputs.vercel-skills;
          subdir = "skills";
          flatten = true;
        };
      };
    };
  };
}
