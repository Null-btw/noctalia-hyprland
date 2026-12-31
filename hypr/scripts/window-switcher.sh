#!/usr/bin/env bash
# Hyprland window switcher using fuzzel (dmenu mode).
# Requires: hyprctl, jq, fuzzel

# Most recently focused first. Each line: address<TAB>label
mapfile -t lines < <(
  hyprctl clients -j | jq -r '
    map(select(.mapped == true and .class != ""))
    | sort_by(.focusHistoryID)
    | .[]
    | "\(.address)\t[\(.workspace.name)] \(.class) - \(.title)"
  '
)

[ "${#lines[@]}" -eq 0 ] && exit 0

# Show only the label column; --index returns the chosen line number (0-based)
idx=$(printf '%s\n' "${lines[@]}" | cut -f2- \
  | fuzzel --dmenu --index --prompt "[null@Null windows]$ ")

[ -z "$idx" ] && exit 0

addr=$(printf '%s' "${lines[$idx]}" | cut -f1)
hyprctl dispatch focuswindow "address:$addr"
