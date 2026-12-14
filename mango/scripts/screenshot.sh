#!/usr/bin/env bash

set -euo pipefail

choice=$(printf '%s\n' Full Area Clipboard Cancel | fuzzel --dmenu --only-match --no-sort --prompt 'Screenshot: ') || exit 0

timestamp="$(date +%F_%H-%M-%S)"
dir="$HOME/Pictures/Screenshots"
file="$dir/$timestamp.png"

select_region() {
  slurp
}

case "$choice" in
  Full)
    mkdir -p "$dir"
    grim "$file"
    ;;
  Area)
    region="$(select_region)" || exit 0
    [ -n "$region" ] || exit 0
    mkdir -p "$dir"
    grim -g "$region" "$file"
    ;;
  Clipboard)
    region="$(select_region)" || exit 0
    [ -n "$region" ] || exit 0
    grim -g "$region" - | wl-copy --type image/png
    ;;
  *)
    exit 0
    ;;
esac
