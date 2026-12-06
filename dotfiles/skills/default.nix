{ config, inputs, lib, ... }:
{
  options.apps.skills.enable = lib.mkEnableOption "agent skills";

  config = lib.mkIf config.apps.skills.enable {
    programs.agent-skills = {
      enable = true;

      inputs = {
        mine = {
          path = ./.;
          link = "${config.dotfiles.root}/skills";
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
