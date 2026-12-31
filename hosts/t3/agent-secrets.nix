{ inputs, ... }:

# Gives T3 the SSH keys and the git signing key from 1Password. The agent-secrets daemon
# keeps the keys in memory and answers only processes of the user services, which T3 and
# its agents are. A service account token comes in on a KubeVirt disk made from the t3-op
# secret.
let
  tokenDir = "/run/op-token";
  socket = "/run/agent-secrets/ssh.sock";
in
{
  # The files on the disk are readable by all users, so the mount changes their modes.
  systemd.mounts = [
    {
      what = "/dev/disk/by-id/virtio-op-token";
      where = tokenDir;
      type = "iso9660";
      options = "ro,overriderockperm,uid=0,gid=0,mode=0400,dmode=0500";
      wantedBy = [ "multi-user.target" ];
    }
  ];

  services.agent-secrets = {
    enable = true;
    package = inputs.agent-secrets.packages.x86_64-linux.default.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [ ./agent-secrets-user-manager.patch ];
    });
    # The Developer vault. Item IDs stay the same when an item is renamed.
    sshKeys = [
      "op://Developer/hvpovu3yb2vmetuhwckjecnmma/private key" # bwees SSH Key
      "op://Developer/d2tnt2lu7nhq37qiyroczoyx2y/private key" # Git Commit Signing
      "op://Developer/zoknyuux5vk25v7s2qjdgfbkhy/private key" # FUTO SSH Key
    ];
    callers = [ { unit = "user@1000.service"; } ];
    user = "bwees";
    tokenFile = "${tokenDir}/token";
  };

  environment.etc = {
    # SSH sessions keep their forwarded agent, because only user services read this file.
    "environment.d/20-agent-secrets.conf".text = ''
      SSH_AUTH_SOCK=${socket}
    '';
    # Ubuntu's agent replaces SSH_AUTH_SOCK when its socket starts.
    "systemd/user/ssh-agent.socket".source = "/dev/null";
  };
}
