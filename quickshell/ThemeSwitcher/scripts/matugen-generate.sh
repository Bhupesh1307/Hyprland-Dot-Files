#!/usr/bin/env bash
# Generates BOTH a dark and a light Matugen theme from a wallpaper.
#
# Usage:  matugen-generate.sh [--apply dark|light] [wallpaper]
#   no wallpaper given -> uses the one currently applied (its path is saved in ~/.cache/wallpaper)
#   --apply MODE       -> also switches Quickshell, kitty, GTK and Hyprland to that mode
#
# Needs the matugen setup from setup-matugen.sh (the template writes themes/matugen.json,
# this script copies it to matugen-dark.json / matugen-light.json and removes it).
set -eu

CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
THEMES="$CFG/quickshell/ThemeSwitcher/themes"
APPLY_SCRIPT="$CFG/quickshell/ThemeSwitcher/scripts/apply-theme.sh"
STATE="$HOME/.cache/quickshell-theme"
WALL_FILE="$HOME/.cache/wallpaper"

apply_mode=""
if [ "${1:-}" = "--apply" ]; then
    apply_mode="${2:?--apply needs dark or light}"
    shift 2
fi
case "$apply_mode" in
    ""|dark|light) ;;
    *) echo "mode must be dark or light"; exit 1 ;;
esac

command -v matugen >/dev/null || { echo "matugen is required: sudo pacman -S matugen"; exit 1; }
command -v jq >/dev/null || { echo "jq is required: sudo pacman -S jq"; exit 1; }

wall="${1:-}"
if [ -z "$wall" ]; then
    [ -f "$WALL_FILE" ] || { echo "No wallpaper saved in $WALL_FILE yet. Pick one first or pass a path."; exit 1; }
    wall=$(head -n1 "$WALL_FILE")
fi
[ -f "$wall" ] || { echo "Wallpaper not found: $wall"; exit 1; }

mkdir -p "$THEMES"

for mode in dark light; do
    # matugen >= 4 asks which source color to use when the image has several, and it asks in a
    # terminal. From Quickshell there is no terminal, so pick one explicitly (index 0, or 1 if 0
    # is rejected, or no flag at all for older matugen). stdin is closed and a timeout is set so
    # a stray prompt can never hang this script.
    timeout 30 matugen image "$wall" --mode "$mode" --source-color-index 0 </dev/null \
        || timeout 30 matugen image "$wall" --mode "$mode" --source-color-index 1 </dev/null \
        || timeout 30 matugen image "$wall" --mode "$mode" </dev/null
    [ -f "$THEMES/matugen.json" ] || {
        echo "matugen did not write $THEMES/matugen.json. Check ~/.config/matugen/config.toml (run setup-matugen.sh)."
        exit 1
    }
    title="Matugen ${mode^}"
    # write to a .tmp name first so the theme picker never sees a half-written file
    jq --arg n "$title" '.name = $n' "$THEMES/matugen.json" > "$THEMES/matugen-$mode.json.tmp"
    mv "$THEMES/matugen-$mode.json.tmp" "$THEMES/matugen-$mode.json"
done
rm -f "$THEMES/matugen.json"

echo "Generated Matugen Dark and Matugen Light from: $wall"

if [ -n "$apply_mode" ]; then
    target="$THEMES/matugen-$apply_mode.json"
    printf '%s\n' "$target" > "$STATE"      # Theme.qml watches this file and reloads
    bash "$APPLY_SCRIPT" "$target"
fi
