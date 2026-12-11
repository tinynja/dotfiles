# My shell settings, shared by every machine and shell (bash, BusyBox sh).
# Loaded from ~/.bashrc and ~/.profile (see .chezmoitemplates/add-rc-loader.sh).

# Load once per shell: a login bash reads .profile, which also loads .bashrc.
[ -n "$MY_RC_LOADED" ] && return
MY_RC_LOADED=1

# Some systems (e.g. ASUS routers) default to umask 000: world-writable files.
[ "$(umask)" = 0000 ] && umask 022

# Vim as the default editor
export EDITOR=vim
export VISUAL="$EDITOR"

# Start tmux, or reattach to the "main" session, in interactive shells.
# Escape hatch if tmux ever breaks: `ssh -t <host> sh` skips this file.
# (Old BusyBox, e.g. on the router, has no `command`: fall back to `which`.)
case $- in *i*) ;; *) return ;; esac
if [ -z "$TMUX" ] && { command -v tmux || which tmux; } >/dev/null 2>&1; then
    exec tmux new-session -A -s main
fi
