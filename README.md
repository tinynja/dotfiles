# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/). `home/` maps to `~`.

## Install
    sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin
    chezmoi init --apply --source ~/.dotfiles https://github.com/tinynja/dotfiles.git

## Usage
    chezmoi diff
    chezmoi apply
