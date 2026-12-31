{
  lib,
  nixosModulesPath,
  pkgs,
  ...
}:

let
  home = "/home/bwees";

  path = [
    "${home}/.local/bin"
    "${home}/.opencode/bin"
    "${home}/.local/share/mise/shims"
    "/run/system-manager/sw/bin"
    "/usr/local/sbin"
    "/usr/local/bin"
    "/usr/sbin"
    "/usr/bin"
    "/sbin"
    "/bin"
    "/snap/bin"
  ];
in
{
  imports = [
    ./agent-secrets.nix
    ./agents.nix
    ./cleanup.nix
    ./git.nix
    ./tailscale.nix
    "${nixosModulesPath}/services/misc/nix-gc.nix"
  ];

  nixpkgs.hostPlatform = "x86_64-linux";
  nix = {
    enable = true;
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
    };
  };

  # cloud-init makes the user. userborn does not evaluate:
  # https://github.com/numtide/system-manager/issues/626
  services.userborn.enable = false;

  system.autoUpgrade = {
    enable = true;
    flake = "github:bwees/environment#t3";
    dates = "*:0/5";
  };

  apps.kube.enable = true;

  environment = {
    # The distribution has these.
    corePackages = lib.mkForce [ ];
    systemPackages = with pkgs; [
      fd
      gh
      jq
      kubectl
      mise
      ripgrep
    ];
    variables.KUBECONFIG = lib.mkForce "${home}/.kube/config:/etc/kube/clusters.yaml";

    etc = {
      # PAM reads this file, so it also applies to SSH commands and the user services.
      environment = {
        text = ''
          PATH="${lib.concatStringsSep ":" path}"
          MISE_TRUSTED_CONFIG_PATHS="${home}:/tmp"
        '';
        replaceExisting = true;
      };

      # One Go compile can use more than 3 GB.
      "environment.d/20-go.conf".text = ''
        GOFLAGS=-p=3
      '';

      "mise/config.toml".source = ../../dotfiles/mise/config.toml;
    };
  };

  systemd.services.earlyoom = {
    description = "Stop the largest process before memory runs out";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      ExecStart = "${lib.getExe pkgs.earlyoom} --avoid ^t3$";
      Restart = "always";
    };
  };

  services.progress-mcp = {
    enable = true;
    user = "bwees";
    viewUrl = "https://t3.tail72746.ts.net:8446";
  };
}
