# PATH
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.pnpm:$PATH"

export PNPM_HOME="$HOME/.pnpm"

# flutter chrome executable
export CHROME_EXECUTABLE="/Applications/Chromium.app/Contents/MacOS/Chromium"

# aliases
alias gro="git rebase origin/HEAD"
alias gpf="git push --force-with-lease"

# Enable history search using up/down arrows
bindkey '^[[A' up-line-or-search
bindkey '^[[B' down-line-or-search

# brew
export HOMEBREW_NO_ENV_HINTS=1

# android tools
export ANDROID_HOME=$HOME/Library/Android/sdk

# history
HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$HOME/.zsh_history"
setopt HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# k3d and `kubectl config use-context` write to ~/.kube/config, so it stays first
export KUBECONFIG="$HOME/.kube/config:$HOME/.kube/clusters.yaml"

if [[ $TERM != "dumb" ]]; then
  eval "$(starship init zsh)"
fi

eval "$(/opt/homebrew/bin/mise activate zsh)"

# simlock, with its agent token from 1Password
simlock() {
  SIMLOCK_URL="https://bwees-fedora.tail72746.ts.net:4700" \
  SIMLOCK_TOKEN="${SIMLOCK_TOKEN:-$(op read 'op://Developer/Simlock Agent Token/credential')}" \
    command simlock "$@"
}

if [[ -r "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration ]]; then
  source "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration
fi

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
