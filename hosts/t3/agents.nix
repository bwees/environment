{ config, lib, ... }:

{
  # agents-flake links the files in a NixOS activation script, which system-manager does not run.
  options.system.activationScripts.agents = lib.mkOption {
    type = lib.types.raw;
    default = { };
  };

  config = {
    apps.agents.enable = true;
    programs.agents.user = "bwees";

    systemd.services.link-agents = {
      description = "Link the agent instructions, skills and settings";
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        User = config.programs.agents.user;
        ExecStart = config.programs.agents.linkCommand;
      };
    };
  };
}
