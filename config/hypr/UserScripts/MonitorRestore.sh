#!/usr/bin/env bash
set -euo pipefail

ACTIVE_FILE="$HOME/.config/hypr/UserConfigs/monitors.lua"
BACKUP_DIR="$HOME/.config/hypr/Monitor_Backups"
GOLDEN_FILE="$BACKUP_DIR/monitors.lua.golden"

mkdir -p "$BACKUP_DIR"

# Build Rofi menu options
OPTIONS="Restore Golden Layout (Stacked + DP-3 HDR)\nSave Current Layout as New Golden Backup\nOpen monitors.lua in Editor"

# Add any timestamped backups if they exist
for f in "$BACKUP_DIR"/monitors_*.lua; do
    [ -e "$f" ] && OPTIONS="$OPTIONS\nRestore: $(basename "$f")"
done

CHOICE=$(printf "%b" "$OPTIONS" | rofi -dmenu -i -p "Monitor Restore")

case "$CHOICE" in
    "Restore Golden Layout (Stacked + DP-3 HDR)")
        if [ -f "$GOLDEN_FILE" ]; then
            cp "$GOLDEN_FILE" "$ACTIVE_FILE"
            hyprctl reload
            notify-send -u normal "Monitor Restore" "Restored Golden Layout and reloaded Hyprland."
        else
            notify-send -u critical "Monitor Restore" "Golden backup not found!"
        fi
        ;;
    "Save Current Layout as New Golden Backup")
        if [ -f "$ACTIVE_FILE" ]; then
            cp "$ACTIVE_FILE" "$BACKUP_DIR/monitors_$(date +%Y%m%d_%H%M%S).lua"
            cp "$ACTIVE_FILE" "$GOLDEN_FILE"
            notify-send -u normal "Monitor Restore" "Saved current monitors.lua as Golden Backup."
        fi
        ;;
    "Open monitors.lua in Editor")
        kitty -e "${EDITOR:-nano}" "$ACTIVE_FILE"
        ;;
    "Restore: "*)
        TARGET="$BACKUP_DIR/${CHOICE#Restore: }"
        if [ -f "$TARGET" ]; then
            cp "$TARGET" "$ACTIVE_FILE"
            hyprctl reload
            notify-send -u normal "Monitor Restore" "Restored $(basename "$TARGET") and reloaded Hyprland."
        fi
        ;;
esac
