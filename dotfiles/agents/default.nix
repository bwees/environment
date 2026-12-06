{ config, inputs, lib, ... }:

{
  options.apps.agents.enable = lib.mkEnableOption "coding agent instructions and skills";

  config = lib.mkIf config.apps.agents.enable {
    programs.agents = {
      enable = true;

      providers = {
        claude.enable = true;
        codex.enable = true;
        opencode.enable = true;
      };

      instructions = "${config.dotfiles.root}/agents/AGENTS.md";

      skills.inputs = {
        mine = {
          path = "${config.dotfiles.root}/skills";
          flatten = true;
        };
        matt = {
          path = inputs.mattpocock-skills;
          subdir = "skills";
          flatten = true;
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
