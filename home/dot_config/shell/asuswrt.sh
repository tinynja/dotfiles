# Asuswrt (ASUS router, Gnuton/Merlin firmware) only. Loaded by rc.sh.

# Defaults to umask 000: world-writable files.
[ "$(umask)" = 0000 ] && umask 022

# Entware's /opt/etc/profile forces TERM=xterm: restore the TERM this shell started with.
if [ -r /proc/$$/environ ]; then
    t=$(tr '\0' '\n' < /proc/$$/environ | sed -n 's/^TERM=//p')
    [ -n "$t" ] && export TERM="$t"
    unset t
fi

# Red hostname, blue path. BusyBox can't expand variables in PS1, so colours
# are baked in here.
e=$(printf '\033')
PS1="\[$e[1;31m\]\h\[$e[0m\]:\[$e[1;34m\]\w\[$e[0m\] \\$ "
unset e
