#!/usr/bin/env bash

set -euo pipefail

case ${1:-} in
  --x11)
    prompt='Clipboard (X11): '
    copy=(xclip -selection clipboard -in -silent)
    ;;
  '')
    prompt='Clipboard: '
    copy=(wl-copy)
    ;;
  *)
    exit 2
    ;;
esac

entry=$(cliphist list | fuzzel --dmenu --only-match --no-run-if-empty --no-sort --layer overlay --prompt "$prompt") || exit 0
[[ -n $entry ]] || exit 0
printf '%s\n' "$entry" | cliphist decode | "${copy[@]}"
