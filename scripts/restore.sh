#!/usr/bin/env zsh
set -e
REPO="$HOME/cachyos-jakoolit-dotfiles"
BACKUP_OLD="$HOME/.config-backup-$(date '+%Y%m%d-%H%M%S')"

mkdir -p "$BACKUP_OLD"
for d in "$REPO/config"/*; do
  name=$(basename "$d")
  [ -d "$HOME/.config/$name" ] && cp -r "$HOME/.config/$name" "$BACKUP_OLD/"
  mkdir -p "$HOME/.config/$name"
  rsync -a "$d/" "$HOME/.config/$name/"
done

echo "Restored configs to ~/.config (previous configs saved to $BACKUP_OLD)."
