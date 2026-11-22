#!/bin/bash

dir=$DOTFILES_DIR

if [[ ! -d $dir/.git ]]; then
  if [[ -e $dir ]] && [[ -n $(ls -A -- "$dir" 2>/dev/null) ]]; then
    printf 'Refusing to clone into non-empty directory: %s\n' "$dir" >&2
    exit 1
  fi
  log "Cloning dotfiles into $dir"
  run git clone "$DOTFILES_REPO" "$dir"
fi

# A real config file here would collide with the stowed symlink. Back it up
# instead of deleting it, and leave an existing symlink alone.
git_config="$HOME/.config/git/config"
if [[ -e $git_config || -L $git_config ]] && [[ ! -L $git_config ]]; then
  backup="$git_config.bak.$(date +%Y%m%d%H%M%S)"
  log "Backing up $git_config to $backup"
  if (( ! DRY_RUN )); then
    mv -- "$git_config" "$backup"
  fi
fi

log "Stowing dotfiles: ${DOTFILES_PACKAGES[*]}"
if (( DRY_RUN )); then
  printf '[dry-run] (cd %q && stow --restow -- %s)\n' "$dir" "${DOTFILES_PACKAGES[*]}"
else
  (
    cd "$dir"
    stow --restow "${DOTFILES_PACKAGES[@]}"
  )
fi
