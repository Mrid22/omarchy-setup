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

# Compare https://, ssh:// and git@ forms of the same repo URL.
normalize_repo_url() {
  local url=${1%.git}
  url=${url#https://}
  url=${url#http://}
  url=${url#ssh://}
  if [[ $url == git@* ]]; then
    url=${url#git@}
    url=${url/:/\/}
  fi
  printf '%s\n' "$url"
}

# Installed plugins live at ~/.config/omarchy/plugins/<id>, and their manifest
# holds the ID Omarchy uses. Match a configured URL to a plugin's origin remote.
plugin_id_for_repo() {
  local wanted manifest dir remote id
  wanted=$(normalize_repo_url "$1")
  for manifest in "$HOME"/.config/omarchy/plugins/*/manifest.json; do
    [[ -f $manifest ]] || continue
    dir=${manifest%/manifest.json}
    remote=$(git -C "$dir" remote get-url origin 2>/dev/null || true)
    [[ $(normalize_repo_url "${remote:-}") == "$wanted" ]] || continue
    id=$(jq -r '.id // empty' "$manifest")
    [[ -n $id ]] && { printf '%s\n' "$id"; return 0; }
  done
  return 1
}

if (( ${#PLUGIN_REPOS[@]} > 0 )); then

  plugins=$(omarchy plugin list --json)

  for repo in "${PLUGIN_REPOS[@]}"; do
    if id=$(plugin_id_for_repo "$repo"); then
      if jq -e --arg id "$id" 'any(.[]; .id == $id)' <<<"$plugins" >/dev/null; then
        if jq -e --arg id "$id" 'any(.[]; .id == $id and .enabled)' <<<"$plugins" >/dev/null; then
          log "Plugin already enabled: $id"
        else
          log "Enabling plugin $id"
          run omarchy plugin enable "$id"
        fi
      else
        log "Plugin $id is installed but not discovered yet; skipping"
      fi
    else
      log "Installing plugin from $repo"
      run omarchy plugin add "$repo" --enable --yes
    fi
  done
fi
