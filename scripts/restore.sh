#!/usr/bin/env zsh
set -e
REPO="$HOME/cachyos-jakoolit-dotfiles"
BACKUP_OLD="$HOME/.config-backup-$(date '+%Y%m%d-%H%M%S')"

mkdir -p "$BACKUP_OLD"
for d in "$REPO/config"/*; do
  [ -d "$d" ] || continue
  name=$(basename "$d")
  [ -d "$HOME/.config/$name" ] && cp -r "$HOME/.config/$name" "$BACKUP_OLD/"
  mkdir -p "$HOME/.config/$name"
  rsync -a "$d/" "$HOME/.config/$name/"
done

for f in "$REPO/home"/.*; do
  [ -f "$f" ] || continue
  name=$(basename "$f")
  [ -f "$HOME/$name" ] && cp -f "$HOME/$name" "$BACKUP_OLD/"
  cp -f "$f" "$HOME/$name"
done

echo "Restored configs and home dotfiles (previous files saved to $BACKUP_OLD)."
