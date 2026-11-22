#!/bin/bash

if already "$DEFAULT_WORKSPACE_LAYOUT" omarchy hyprland workspace layout default; then
  log "Workspace layout already $DEFAULT_WORKSPACE_LAYOUT"
else
  already_status=$?
  (( already_status == 1 )) || exit "$already_status"
  log "Setting workspace layout to $DEFAULT_WORKSPACE_LAYOUT"
  run omarchy hyprland workspace layout default "$DEFAULT_WORKSPACE_LAYOUT"
fi


log "Installling shell plugins"

if (( ${#PLUGIN_IDS[@]} != ${#PLUGIN_REPOS[@]} )); then
  printf 'PLUGIN_IDS and PLUGIN_REPOS must have the same number of entries\n' >&2
  exit 1
fi

if (( ${#PLUGIN_IDS[@]} > 0 )); then

  plugins=$(omarchy plugin list --json)

  for i in "${!PLUGIN_IDS[@]}"; do
    id=${PLUGIN_IDS[$i]}
    repo=${PLUGIN_REPOS[$i]}

    if jq -e --arg id "$id" 'any(.[]; .id == $id)' <<<"$plugins" >/dev/null; then
      if jq -e --arg id "$id" 'any(.[]; .id == $id and .enabled)' <<<"$plugins" >/dev/null; then
        log "Plugin already enabled: $id"
      else
        log "Enabling plugin $id"
        run omarchy plugin enable "$id"
      fi
    else
      log "Installing plugin $id from $repo"
      run omarchy plugin add "$repo" --enable --yes
    fi
  done
fi
