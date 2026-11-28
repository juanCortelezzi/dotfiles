export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:="$HOME/.config"}
export XDG_CACHE_HOME=${XDG_CACHE_HOME:="$HOME/.cache"}
export XDG_DATA_HOME=${XDG_DATA_HOME:="$HOME/.local/share"}
export XDG_STATE_HOME=${XDG_STATE_HOME:="$HOME/.local/state"}

ZDOTDIR="$XDG_CONFIG_HOME/zsh"

export LANG=${LANG:-C.UTF-8}
export TERMINAL="alacritty"
export VISUAL="nvim"
export EDITOR="nvim"
export BROWSER="zen-browser"

export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export NODE_REPL_HISTORY="$XDG_STATE_HOME/node_repl_history"
export VOLTA_HOME="$XDG_DATA_HOME/volta"
export BUN_INSTALL="$XDG_DATA_HOME/bun"

export RUSTUP_HOME="$XDG_DATA_HOME/rust/rustup"
export CARGO_HOME="$XDG_DATA_HOME/rust/cargo"

export OPAMROOT="$XDG_DATA_HOME/opam"
export GOPATH="$XDG_DATA_HOME/golang/gopath"
export SDKMAN_DIR="$XDG_DATA_HOME/sdkman"
export MIX_XDG=1

export PASSWORD_STORE_DIR="$XDG_CONFIG_HOME/pass-store"
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc"
export GNUPGHOME="$XDG_CONFIG_HOME/gnupg"
export PARALLEL_HOME="$XDG_CONFIG_HOME/parallel"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
export ANDROID_USER_HOME="$XDG_DATA_HOME/android"
export LESSHISTFILE="-"
export SQLITE_HISTORY="$XDG_STATE_HOME/sqlite_history"
export WINEPREFIX="${WINEPREFIX:-$XDG_DATA_HOME/wine}"
export KUBECACHEDIR="${KUBECACHEDIR:-$XDG_CACHE_HOME/kube}"
[[ -z ${KUBECONFIG:-} && -r /etc/rancher/k3s/k3s.yaml ]] && export KUBECONFIG=/etc/rancher/k3s/k3s.yaml
[[ -f $XDG_CONFIG_HOME/wgetrc ]] && export WGETRC="$XDG_CONFIG_HOME/wgetrc"

typeset -gU path PATH
() {
  local -a user_bins=("$HOME/.local/bin" "$GOPATH/bin" "$CARGO_HOME/bin" "$BUN_INSTALL/bin" "$VOLTA_HOME/bin")
  local -a user_bins_not_in_path=(${user_bins:|path})
  path=($user_bins_not_in_path $path)
}
export PATH
