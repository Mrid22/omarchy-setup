#!/bin/bash

# `omarchy default agent <name>` execs the agent (or opens a floating terminal
# to install it), so set the default file directly instead of launching it.
agent_file="$HOME/.config/omarchy/defaults/agent"
if [[ -f $agent_file ]] && [[ $(<"$agent_file") == "$DEFAULT_AGENT" ]]; then
  log "Default agent already $DEFAULT_AGENT"
else
  log "Setting default agent to $DEFAULT_AGENT"
  write_file "$agent_file" "$DEFAULT_AGENT"
fi

if already "$DEFAULT_BROWSER" omarchy default browser; then
  log "Default browser already $DEFAULT_BROWSER"
else
  # Install first: setting a missing browser opens a floating installer terminal.
  if ! command -v "$BROWSER_COMMAND" >/dev/null 2>&1; then
    log "Installing browser $DEFAULT_BROWSER"
    run omarchy install browser "$DEFAULT_BROWSER"
  fi
  log "Setting default browser to $DEFAULT_BROWSER"
  run omarchy default browser "$DEFAULT_BROWSER"
fi

if already "$DEFAULT_TERMINAL" omarchy default terminal; then
  log "Default terminal already $DEFAULT_TERMINAL"
else
  if ! command -v "$DEFAULT_TERMINAL" >/dev/null 2>&1; then
    log "Installing terminal $DEFAULT_TERMINAL"
    run omarchy install terminal "$DEFAULT_TERMINAL"
  fi
  log "Setting default terminal to $DEFAULT_TERMINAL"
  run omarchy default terminal "$DEFAULT_TERMINAL"
fi

log "Configuring git identity"
run omarchy setup git --name "$GIT_NAME" --email "$GIT_EMAIL"

log "Installing packages: ${PACMAN_PACKAGES[*]}"
run omarchy pkg add "${PACMAN_PACKAGES[@]}"

if (( DRY_RUN )) || omarchy pkg aur accessible; then
  log "Installing AUR packages: ${AUR_PACKAGES[*]}"
  run omarchy pkg aur add "${AUR_PACKAGES[@]}"
else
  log "AUR unavailable; skipping AUR packages: ${AUR_PACKAGES[*]}"
fi
