{ config, ... }:
{
  imports = [
    ./macos.nix
    ./packages.nix
  ];

  apps = {
    agents = {
      enable = true;
      dotfilesRoot = config.dotfiles.root;
    };
    agentSecrets.enable = true;
    aldente.enable = true;
    futoBackups.enable = true;
    ghostty.enable = true;
    git.enable = true;
    kiri.enable = true;
    kube.enable = true;
    mise.enable = true;
    notion.enable = true;
    onePassword.enable = true;
    spotify.enable = true;
    ssh.enable = true;
    starship.enable = true;
    t3.enable = true;
    tailmux.enable = true;
    vorssaint.enable = true;
    vscode.enable = true;
    zsh.enable = true;
  };
}
