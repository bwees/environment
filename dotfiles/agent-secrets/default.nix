{ config, lib, ... }:

{
  options.apps.agentSecrets.enable = lib.mkEnableOption "1Password SSH keys for coding agents";

  config = lib.mkIf config.apps.agentSecrets.enable {
    services.agent-secrets = {
      enable = true;
      allowedApps = [
        {
          identifier = "com.t3tools.t3code";
          teamId = "ARK85ZXQ4Z";
        }
      ];
      # Item IDs stay the same when an item is renamed.
      sshKeys = [
        "op://Developer/hvpovu3yb2vmetuhwckjecnmma/private key" # bwees SSH Key
        "op://Developer/d2tnt2lu7nhq37qiyroczoyx2y/private key" # Git Commit Signing
        "op://FUTO/jfvx3py3blv4knifj5g3xfh3qa/private key" # FUTO SSH Key
      ];
    };
  };
}
