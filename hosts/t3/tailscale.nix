{
  config,
  lib,
  nixosModulesPath,
  ...
}:

let
  routes = {
    "443" = 3773; # T3 Code
    "8446" = config.services.progress-mcp.viewPort;
  };
  stub =
    type: default:
    lib.mkOption {
      inherit type default;
      internal = true;
    };
in
{
  imports = [ "${nixosModulesPath}/services/networking/tailscale.nix" ];

  # Options that the NixOS module reads and system-manager does not have.
  options = {
    networking = {
      dhcpcd = stub lib.types.raw { };
      networkmanager.enable = stub lib.types.bool false;
      resolvconf.enable = stub lib.types.bool false;
      useNetworkd = stub lib.types.bool false;
    };
    systemd.network = stub lib.types.raw { };
  };

  config = {
    services.tailscale = {
      enable = true;
      # cloud-init writes this key on first boot.
      authKeyFile = "/var/lib/tailscale-authkey";
      # T3 calls `tailscale serve` as bwees.
      extraSetFlags = [ "--operator=bwees" ];
    };

    systemd.services.tailscale-routes = {
      description = "HTTPS routes to the local services";
      wantedBy = [ "multi-user.target" ];
      after = [ "tailscaled-autoconnect.service" ];
      requires = [ "tailscaled.service" ];
      path = [ config.services.tailscale.package ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = lib.concatStrings (
        lib.mapAttrsToList (https: port: ''
          tailscale serve --bg --https=${https} http://127.0.0.1:${toString port}
        '') routes
      );
    };
  };
}
