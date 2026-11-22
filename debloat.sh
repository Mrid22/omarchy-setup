#!/bin/bash

log "Removing webapps"
run omarchy webapp remove all

if (( ${#DROP_PACKAGES[@]} > 0 )); then
  log "Dropping packages: ${DROP_PACKAGES[*]}"
  run omarchy pkg drop "${DROP_PACKAGES[@]}"
fi

