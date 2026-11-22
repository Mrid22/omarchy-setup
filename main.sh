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

log() {
  printf '[setup] %s\n' "$*"
}

run() {
  if (( DRY_RUN )); then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
    return 0
  fi
  "$@"
}

write_file() {
  local path=$1 content=$2
  if (( DRY_RUN )); then
    printf '[dry-run] write %q: %s\n' "$path" "$content"
    return 0
  fi
  mkdir -p -- "$(dirname -- "$path")"
  printf '%s\n' "$content" >"$path"
}

# already <expected> <getter command...>
already() {
  local expected=$1 current
  shift
  current=$("$@" 2>/dev/null || true)
  [[ $current == "$expected" ]]
}

trap 'status=$?; printf "Setup failed (exit %d) at line %d: %s\n" "$status" "$LINENO" "$BASH_COMMAND" >&2; exit "$status"' ERR

# Preflight: these are needed before any module can do useful work.
for cmd in omarchy git; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$cmd" >&2
    exit 1
  fi
done

# shellcheck source=/dev/null
. "$SCRIPT_DIR/config.sh"
# shellcheck source=/dev/null
. "$SCRIPT_DIR/omarchy.sh"
# shellcheck source=/dev/null
. "$SCRIPT_DIR/apps.sh"
# shellcheck source=/dev/null
. "$SCRIPT_DIR/keyd.sh"
# shellcheck source=/dev/null
. "$SCRIPT_DIR/dotfiles.sh"

log "Setup complete"
