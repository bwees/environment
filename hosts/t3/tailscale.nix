{
  config,
  lib,
  nixosModulesPath,
  ...
}:

let
  viewPort = 8446;
  tailscale = lib.getExe config.services.tailscale.package;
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

    systemd.services.progress-mcp = {
      after = [ "tailscaled-set.service" ];
      postStart = "${tailscale} serve --bg --https=${toString viewPort} http://127.0.0.1:${toString config.services.progress-mcp.viewPort}";
    };
  };
}
