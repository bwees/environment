{
  config,
  lib,
  pkgs,
  ...
}:

let
  namespace = "operators";
  serviceAccount = "agent-kubectl";
  tokenLifetime = "1h";

  kubeSshCred = pkgs.writeShellApplication {
    name = "kube-ssh-cred";
    runtimeInputs = [
      pkgs.jq
      pkgs.openssh
    ];
    text = ''
      ssh -nT -o BatchMode=yes "$1" \
        kubectl create token ${serviceAccount} -n ${namespace} --duration=${tokenLifetime} -o json |
        jq -c '{
          apiVersion: "client.authentication.k8s.io/v1",
          kind: "ExecCredential",
          status: (.status | { token, expirationTimestamp }),
        }'
    '';
  };
in
{
  options.apps.kube.enable = lib.mkEnableOption "kube clusters and tokens over SSH";

  config = lib.mkIf config.apps.kube.enable {
    environment = {
      # nix-darwin drops the store reference of a plain path, so garbage collection deletes the file: https://github.com/nix-darwin/nix-darwin/blob/4cff07de74b50e64bdd68cd4e722ab5b6b35ee48/modules/system/etc.nix#L38
      etc."kube/clusters.yaml".source = "${./clusters.yaml}";
      # k3d and `kubectl config use-context` write to ~/.kube/config, so it stays first
      variables.KUBECONFIG = "$HOME/.kube/config:/etc/kube/clusters.yaml";
      systemPackages = [ kubeSshCred ];
    };
  };
}
