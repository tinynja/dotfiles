#!/bin/sh
# Rebuild ~ from this repo after a reboot, for machines whose home is in RAM.
# Hooked in by home/.chezmoiscripts/run_onchange_<platform>-*.sh.tmpl

REPO=$(cd "$(dirname "$0")/.." && pwd)
LOG=/tmp/dotfiles-boot.log

CHEZMOI=$(which chezmoi 2>/dev/null)
# Asuswrt: Entware's /opt may not be mounted yet, use its real path on the drive ($1 = mount point).
[ -x "$CHEZMOI" ] || CHEZMOI=$1/entware/bin/chezmoi

export HOME=/root
umask 022                            # router default (000) makes files world-writable

{
    echo "=== $(date)"
    "$CHEZMOI" init --source "$REPO" &&
        "$CHEZMOI" apply --force
    echo "exit: $?"
} >"$LOG" 2>&1
