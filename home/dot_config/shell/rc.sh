# My shell settings, shared by every machine and shell (bash, BusyBox sh).
# Loaded from ~/.bashrc and ~/.profile (see .chezmoitemplates/add-rc-loader.sh).

# Load once per shell: a login bash reads .profile, which also loads .bashrc.
[ -n "$MY_RC_LOADED" ] && return
MY_RC_LOADED=1

# Aliases
alias iperf=iperf3
alias untar='tar -xzf'

# Vim as the default editor
export EDITOR=vim
export VISUAL="$EDITOR"

# Add $HOME/.local/bin to PATH
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

# Platform-specific settings, each detected by a file only that platform has.
[ -d /jffs ] && . ~/.config/shell/asuswrt.sh
[ -f /etc/unraid-version ] && . ~/.config/shell/unraid.sh

# mise: activate where installed (bash only)
[ -n "$BASH_VERSION" ] && command -v mise >/dev/null 2>&1 && eval "$(mise activate bash)"

# Start tmux, or reattach to the "main" session, in interactive shells.
# If tmux fails to start, stay in the plain shell instead of disconnecting.
# Escape hatch anyway: `ssh -t <host> sh` skips this file.
# (Old BusyBox, e.g. on the router, has no `command`: fall back to `which`.)
case $- in *i*) ;; *) return ;; esac
if [ -z "$TMUX" ] && { command -v tmux || which tmux; } >/dev/null 2>&1; then
    tmux new-session -A -s main && exit
    echo "tmux failed to start; continuing in a plain shell." >&2
fi
