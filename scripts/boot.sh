#!/bin/sh
# Rebuild ~ from this repo after a reboot, for machines whose home is in RAM.
# Hooked into /jffs/scripts/post-mount by
# home/.chezmoiscripts/run_onchange_asuswrt-post-mount.sh.tmpl

REPO=$(cd "$(dirname "$0")/.." && pwd)
DRIVE=$(dirname "$REPO")
CHEZMOI=$DRIVE/entware/bin/chezmoi   # real path: /opt may not be mounted yet
LOG=/tmp/dotfiles-boot.log

export HOME=/root
umask 022                            # router default (000) makes files world-writable

{
    echo "=== $(date)"
    "$CHEZMOI" init --source "$REPO" &&
        "$CHEZMOI" apply --force
    echo "exit: $?"
} >"$LOG" 2>&1
