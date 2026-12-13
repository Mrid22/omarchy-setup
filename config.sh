#!/bin/bash

GIT_NAME="Mrid22"
GIT_EMAIL="mridulaga@outlook.com"

DEFAULT_AGENT="opencode"
DEFAULT_BROWSER="zen"
BROWSER_COMMAND="zen-browser"
DEFAULT_TERMINAL="kitty"
DEFAULT_WORKSPACE_LAYOUT="dwindle"


DOTFILES_REPO="git@github.com:Mrid22/dotfiles.git"
DOTFILES_DIR="$HOME/dotfiles"


DOTFILES_PACKAGES=(git hyprland omarchy kitty)

PACKAGES=(godot reaper proton-vpn-cli stow github-cli git-delta omarchy-zsh)
AUR_PACKAGES=(audacity4-bin)
DROP_PACKAGES=(chromium)


# Shell plugins: git URLs. The plugin ID is read from each repo's manifest.json.
PLUGIN_REPOS=(
  https://github.com/tharinfernando/omarchy-protonvpn.git
  https://github.com/avillagran/omarchy-device-guide.git
)
