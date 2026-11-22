#!/bin/bash

keyd_src="$SCRIPT_DIR/keyd.conf"
keyd_dest=/etc/keyd/default.conf

log "Ensuring keyd is installed"
run omarchy pkg add keyd

changed=0
if [[ ! -f $keyd_dest ]] || ! cmp -s -- "$keyd_src" "$keyd_dest"; then
  changed=1
  log "Installing keyd config: $keyd_dest"
  if (( ! DRY_RUN )); then
    sudo tee "$keyd_dest" <"$keyd_src" >/dev/null
  fi
fi

# Enable unconditionally: a matching config says nothing about service state.
log "Ensuring keyd service is enabled"
run sudo systemctl enable --now keyd

if (( changed )); then
  log "Reloading keyd"
  run sudo keyd reload
fi
