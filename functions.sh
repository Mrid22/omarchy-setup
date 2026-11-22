log() {
  local file=${BASH_SOURCE[1]:-$0}
  file=${file##*/}
  printf '\033[34m%s\033[0m: %s\n' "${file%.sh}" "$*"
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
# Returns 0 if the current value matches, 1 if it differs, 2 if the getter failed.
already() {
  local expected=$1 current
  shift
  if ! current=$("$@" 2>/dev/null); then
    printf 'Failed to read current value: %s\n' "$*" >&2
    return 2
  fi
  [[ $current == "$expected" ]]
}

