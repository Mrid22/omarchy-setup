#!/bin/bash

# Personal values and choices: edit this file to rebrand the setup.

GIT_NAME="Mrid22"
GIT_EMAIL="mridulaga@outlook.com"

DEFAULT_AGENT="opencode"
DEFAULT_BROWSER="zen"
DEFAULT_TERMINAL="kitty"
DEFAULT_WORKSPACE_LAYOUT="dwindle"


DOTFILES_REPO="git@github.com:Mrid22/dotfiles.git"
DOTFILES_DIR="$HOME/dotfiles"


DOTFILES_PACKAGES=(git hyprland)

PACMAN_PACKAGES=(godot reaper proton-vpn-cli)
AUR_PACKAGES=(audacity4-bin)


# Shell plugins: PLUGIN_REPOS[i] must be the repo for PLUGIN_IDS[i].
PLUGIN_IDS=(tharin.protonvpn)
PLUGIN_REPOS=(https://github.com/tharinfernando/omarchy-protonvpn.git)
