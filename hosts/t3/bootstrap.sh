#!/usr/bin/env bash
# cloud-init runs this script as root on the first boot of the T3 VM. Nix manages the system
# after that. The tools that the script installs from their vendors update themselves.
set -euo pipefail

[ ! -e /nix/var/nix/profiles/system-manager-profiles ] || exit 0

user=bwees
uid=$(id -u "$user")
export HOME=/root
export DEBIAN_FRONTEND=noninteractive
export NIX_CONFIG="experimental-features = nix-command flakes"

as_user() {
  runuser -l "$user" -c "export XDG_RUNTIME_DIR=/run/user/$uid; set -eu; $1"
}

apt-get update
apt-get install -y build-essential git podman python3-venv qemu-guest-agent rsync unzip zip
systemctl start qemu-guest-agent

curl --proto '=https' --tlsv1.2 -fsSL https://nixos.org/nix/install | sh -s -- --daemon --yes
/nix/var/nix/profiles/default/bin/nix run github:bwees/environment#system-manager -- \
  switch --flake "github:bwees/environment#t3"

as_user "curl -fsSL https://claude.ai/install.sh | bash"
as_user "curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh"
as_user "curl -fsSL https://opencode.ai/install | bash -s -- --no-modify-path"
as_user "mise install"

as_user "curl -fsSL https://t3.codes/install.sh | sh"
loginctl enable-linger "$user"
# A login during this script starts the manager with the old environment.
systemctl restart "user@$uid"
as_user "t3 service install"
"/home/$user/.local/bin/t3" browser setup --base-dir "/home/$user/.t3"
as_user "t3 service protect --yes"
as_user "t3 service restart"
