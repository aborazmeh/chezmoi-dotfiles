# shellcheck shell=bash
basename_without_extension() {
  echo "${1%.*}"
}

watch_aria2c() {
  while inotifywait -qqe modify "$1"; do
    aria2c -i "$1"
  done
}

clip_watch() {
  # shellcheck disable=SC2016
  wl-paste --watch sh -c 'printf "%s\n" "$(cat)"'
}

clip_notify() {
  while clipnotify; do
    wl-paste
  done
}

log() {
  local RED='\033[0;31m'
  local GREEN='\033[0;32m'
  local YELLOW='\033[1;33m'
  local BLUE='\033[0;34m'
  local NC='\033[0m'

  local level="$1"
  local message="$2"
  local label="$3"

  local color="$NC"
  local stream=1
  case "$level" in
  info)
    label="${label:-INFO}"
    color="$BLUE"
    ;;
  success)
    label="${label:-SUCCESS}"
    color="$GREEN"
    ;;
  ok)
    label="${label:-OK}"
    color="$GREEN"
    ;;
  warning)
    label="${label:-WARNING}"
    color="$YELLOW"
    ;;
  error)
    label="${label:-ERROR}"
    color="$RED"
    stream=2
    ;;
  title)
    echo -e "\n\033[1m━━━  $message  ━━━\033[0m"
    return
    ;;
  *)
    echo -e "$message"
    return
    ;;
  esac

  echo -e "${color}[${label}]${NC}$(printf '%*s' $((8 - ${#label} - 2 < 0 ? 0 : 8 - ${#label} - 2)) '')$message" >&$stream
}
