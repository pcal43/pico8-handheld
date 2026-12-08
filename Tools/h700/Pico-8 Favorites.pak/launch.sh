#!/bin/sh

LOG_DIR="${LOGS_PATH:-${SDCARD_PATH:-/mnt/sdcard}/.userdata/${PLATFORM:-h700}/logs}"
LOG_FILE="$LOG_DIR/pico8-favsync-tool.log"

if ! mkdir -p "$LOG_DIR"; then
  echo "Could not create log directory: $LOG_DIR" >&2
  exit 1
fi
if ! exec >>"$LOG_FILE" 2>&1; then
  echo "Could not open launcher log: $LOG_FILE" >&2
  exit 1
fi

cleanup() {
  killall minui-presenter >/dev/null 2>&1 || true
}

trap 'status=$?; cleanup; printf "pico8-favsync tool exited at (%s) with status %s.\n" "$(date)" "$status"' 0
printf 'pico8-favsync tool started at (%s).\n' "$(date)"
printf 'launcher: %s\n' "$0"
printf 'platform: %s\n' "${PLATFORM:-unset}"
printf 'sd card: %s\n' "${SDCARD_PATH:-unset}"
printf 'logs: %s\n' "$LOG_DIR"

PAK_DIR="$(CDPATH= cd "$(dirname "$0")" 2>/dev/null && pwd)"
if [ -z "$PAK_DIR" ]; then
  echo "Could not resolve the pak directory from: $0"
  exit 1
fi
export PATH="$PAK_DIR/bin/${PLATFORM:-h700}:$PATH"
SYNC_SCRIPT="$PAK_DIR/pico8-favsync"
printf 'pak directory: %s\nsync script: %s\n' "$PAK_DIR" "$SYNC_SCRIPT"

presenter_path="$(command -v minui-presenter 2>/dev/null)"
if [ -z "$presenter_path" ]; then
  echo "minui-presenter not found" >&2
  exit 127
fi
printf 'minui-presenter: %s\n' "$presenter_path"

show_message() {
  message="$1"
  seconds="$2"
  confirm="$3"

  if [ -z "$seconds" ]; then
    seconds="forever"
  fi

  killall minui-presenter >/dev/null 2>&1 || true
  printf '%s\n' "$message" >&2

  if [ "$seconds" = "forever" ]; then
    minui-presenter --message "$message" --timeout -1 &
  elif [ "$confirm" = "yes" ]; then
    minui-presenter --message "$message" --confirm-show --confirm-text "CONTINUE" --timeout "$seconds"
  else
    minui-presenter --message "$message" --timeout "$seconds"
  fi
}

if [ ! -f "$SYNC_SCRIPT" ]; then
  echo "Bundled sync script not found: $SYNC_SCRIPT"
  exit 2
fi
if [ ! -x "$SYNC_SCRIPT" ]; then
  echo "Bundled sync script is not executable: $SYNC_SCRIPT"
  exit 126
fi

show_message "Downloading Pico-8 favorites..." forever

"$SYNC_SCRIPT"
sync_status=$?
printf 'sync script exited with status %s\n' "$sync_status"

case "$sync_status" in
  0)
    show_message "Downloading Pico-8 favorites...done." 30 yes
    ;;
  2)
    show_message "Downloading Pico-8 favorites...failed.\nThere was a network connection issue. Make sure your Wi-Fi is on." 30 yes
    ;;
  *)
    show_message "Downloading Pico-8 favorites...failed.\nThere was an error updating the files. Check pico8-favsync.log." 30 yes
    ;;
esac
presenter_status=$?
printf 'result presenter exited with status %s\n' "$presenter_status"

exit "$sync_status"
