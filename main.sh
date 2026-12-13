#!/bin/bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

DRY_RUN=0
case ${1:-} in
  --dry-run) DRY_RUN=1 ;;
  "") ;;
  *)
    printf 'Usage: %s [--dry-run]\n' "$0" >&2
    exit 2
    ;;
esac


trap 'status=$?; printf "Setup failed (exit %d) at line %d: %s\n" "$status" "$LINENO" "$BASH_COMMAND" >&2; exit "$status"' ERR

# Preflight: these are needed before any module can do useful work.
for cmd in omarchy git; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$cmd" >&2
    exit 1
  fi
done

. "$SCRIPT_DIR/functions.sh"
. "$SCRIPT_DIR/config.sh"
. "$SCRIPT_DIR/omarchy.sh"
. "$SCRIPT_DIR/apps.sh"
. "$SCRIPT_DIR/keyd.sh"
. "$SCRIPT_DIR/dotfiles.sh"
. "$SCRIPT_DIR/mise.sh"
. "$SCRIPT_DIR/shell.sh"
. "$SCRIPT_DIR/debloat.sh"

log "Setup complete"
