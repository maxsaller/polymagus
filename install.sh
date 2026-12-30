#!/usr/bin/env bash
# Installs or removes Polymagus.pak in the Baldur's Gate 3 Mods folder.
# The folder is found automatically. Set BG3_DIR to choose it yourself.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
pak="Polymagus.pak"
game="Larian Studios/Baldur's Gate 3"
prefix="steamapps/compatdata/1086940/pfx/drive_c/users/steamuser/AppData/Local/$game"
flatpak="$HOME/.var/app/com.valvesoftware.Steam"

# Every place the game may keep its data, one per line.
candidates() {
  # Native Linux build
  echo "${XDG_DATA_HOME:-$HOME/.local/share}/$game"
  echo "$HOME/.local/share/$game"
  echo "$flatpak/.local/share/$game"
  echo "$flatpak/data/$game"
  # Proton, in every Steam library
  local root vdf
  for root in "$HOME/.local/share/Steam" "$HOME/.steam/steam" "$HOME/.steam/root" \
              "$flatpak/.local/share/Steam" "$flatpak/data/Steam" "$HOME/snap/steam/common/.local/share/Steam"; do
    echo "$root/$prefix"
    vdf="$root/steamapps/libraryfolders.vdf"
    if [ -f "$vdf" ]; then
      sed -n 's/^[[:space:]]*"path"[[:space:]]*"\(.*\)".*$/\1/p' "$vdf" | while IFS= read -r lib; do
        echo "$lib/$prefix"
      done
    fi
  done
  # macOS, and Windows with Git Bash
  echo "$HOME/Documents/$game"
  if [ -n "${LOCALAPPDATA:-}" ]; then echo "$LOCALAPPDATA/$game"; fi
}

# If several exist, use the one the game wrote to last.
find_game() {
  local dir file best="" best_file=""
  while IFS= read -r dir; do
    [ -d "$dir" ] || continue
    file="$dir/PlayerProfiles/Public/modsettings.lsx"
    if [ -z "$best" ]; then
      best="$dir"; best_file="$file"
    elif [ -f "$file" ] && { [ ! -f "$best_file" ] || [ "$file" -nt "$best_file" ]; }; then
      best="$dir"; best_file="$file"
    fi
  done < <(candidates)
  echo "$best"
}

action="${1:-install}"
bg3="${BG3_DIR:-}"
if [ -z "$bg3" ]; then bg3="$(find_game)"; fi

if [ -z "$bg3" ] || [ ! -d "$bg3" ]; then
  echo "Couldn't find the Baldur's Gate 3 data folder${bg3:+: $bg3}" >&2
  echo "Start the game once and try again, or run: make $action BG3_DIR=\"/path/to/Baldur's Gate 3\"" >&2
  exit 1
fi
mods="$bg3/Mods"

if [ "$action" = "where" ]; then
  echo "$mods"
  exit 0
fi

if pgrep -x 'bg3|bg3_dx11.exe|bg3.exe' >/dev/null 2>&1; then
  echo "Baldur's Gate 3 is running. Quit the game and try again." >&2
  exit 1
fi

case "$action" in
  install)
    mkdir -p -- "$mods"
    if cmp -s -- "$here/$pak" "$mods/$pak"; then
      echo "Polymagus is already up to date in $mods"
      exit 0
    fi
    # Copy next to the old file first, so a failed copy never leaves a broken mod.
    cp -- "$here/$pak" "$mods/$pak.new"
    mv -f -- "$mods/$pak.new" "$mods/$pak"
    echo "Installed Polymagus in $mods"
    ;;
  uninstall)
    if [ -e "$mods/$pak" ]; then
      rm -f -- "$mods/$pak"
      echo "Removed Polymagus from $mods"
    else
      echo "Polymagus isn't installed in $mods"
    fi
    ;;
  *)
    echo "Usage: $0 [install|uninstall|where]" >&2
    exit 1
    ;;
esac
