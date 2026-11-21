[ -z "$LOCALBIN" ] && {
    export LOCALBIN="$HOME/.local/bin" && \
    PATH="$LOCALBIN:$PATH"
}
[ -d "${XDG_CONFIG_HOME:-$HOME/.config}/zsh" ] && \
    export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

export EDITOR=nvim
export VISUAL=nvim
export BROWSER=firefox

export LESSHISTFILE=/dev/null

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_RUNTIME_DIR="/tmp/runtime-$USER"
