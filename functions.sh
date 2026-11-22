log() {
  local file=${BASH_SOURCE[1]:-$0}
  file=${file##*/}
  printf '[%s] %s\n' "${file%.sh}" "$*"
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

