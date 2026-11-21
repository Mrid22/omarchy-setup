#!/bin/sh

omarchy pkg add stow

rm ~/.config/git/config
git clone git@github:Mrid22/dotfiles
cd $HOME/dotfiles
stow *
cd ~/omarchy-setup
