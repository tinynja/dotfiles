# My shell settings, shared by every machine and shell (bash, BusyBox sh).
# Loaded from ~/.bashrc and ~/.profile (see .chezmoitemplates/add-rc-loader.sh).

# Load once per shell: a login bash reads .profile, which also loads .bashrc.
[ -n "$MY_RC_LOADED" ] && return
MY_RC_LOADED=1

# Aliases
alias iperf=iperf3

# Some systems (e.g. ASUS routers) default to umask 000: world-writable files.
[ "$(umask)" = 0000 ] && umask 022

# Vim as the default editor
export EDITOR=vim
export VISUAL="$EDITOR"

# Entware's /opt/etc/profile forces TERM=xterm: restore the TERM this shell started with.
if [ -r /proc/$$/environ ]; then
    t=$(tr '\0' '\n' < /proc/$$/environ | sed -n 's/^TERM=//p')
    [ -n "$t" ] && export TERM="$t"
    unset t
fi

# Router (Asuswrt has /jffs): red hostname, blue path. Its BusyBox can't expand
# variables in PS1, so colours are baked in here.
if [ -d /jffs ]; then
    e=$(printf '\033')
    PS1="\[$e[1;31m\]\h\[$e[0m\]:\[$e[1;34m\]\w\[$e[0m\] \\$ "
    unset e
fi

# Start tmux, or reattach to the "main" session, in interactive shells.
# If tmux fails to start, stay in the plain shell instead of disconnecting.
# Escape hatch anyway: `ssh -t <host> sh` skips this file.
# (Old BusyBox, e.g. on the router, has no `command`: fall back to `which`.)
case $- in *i*) ;; *) return ;; esac
if [ -z "$TMUX" ] && { command -v tmux || which tmux; } >/dev/null 2>&1; then
    tmux new-session -A -s main && exit
    echo "tmux failed to start; continuing in a plain shell." >&2
fi
