#!/bin/sh
# Keep this machine's own file (distro default); only make sure it loads mine.
# Used by modify_dot_bashrc.tmpl and modify_dot_profile.tmpl.
LINE='[ -f ~/.config/shell/rc.sh ] && . ~/.config/shell/rc.sh'

contents=$(cat)
case $contents in
*"$LINE"*) printf '%s\n' "$contents" ;;
*)
    [ -n "$contents" ] && printf '%s\n\n' "$contents"
    printf '# My settings (added by chezmoi, see dotfiles repo)\n%s\n' "$LINE"
    ;;
esac
