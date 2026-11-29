{ system, username, ... }:

{
  system.primaryUser = username;
  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;
  nixpkgs.hostPlatform = system;

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  nix-homebrew = {
    enable = true;
    enableRosetta = true;
    user = username;
  };

  users.users.${username} = {
    description = "${username}";
    home = "/Users/${username}";
  };

  system.activationScripts.applications.text = ''
    echo "checking for Rosetta 2..."
    if [ ! -f /Library/Apple/usr/libexec/oah/libRosettaRuntime ]; then
      echo "Installing Rosetta 2..."
      /usr/sbin/softwareupdate --install-rosetta --agree-to-license || true
    fi

    echo "checking for Xcode Command Line Tools..."
    if ! xcode-select -p >/dev/null 2>&1; then
      echo "Installing Xcode Command Line Tools..."
      /usr/bin/xcode-select --install || true
    fi
  '';
}
