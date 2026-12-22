#!/usr/bin/env zsh
set -e
REPO="$HOME/cachyos-jakoolit-dotfiles"
DIRS=(hypr waybar rofi kitty swaync wallust wlogout)

for d in "${DIRS[@]}"; do
  if [ -d "$HOME/.config/$d" ]; then
    mkdir -p "$REPO/config/$d"
    rsync -a --delete --exclude='.git' "$HOME/.config/$d/" "$REPO/config/$d/"
  fi
done

pacman -Qqe > "$REPO/installed-packages.txt"

cd "$REPO"
git add -A
if git diff --cached --quiet; then
  echo "Dotfiles are already up to date."
else
  git commit -m "Backup dotfiles: $(date '+%Y-%m-%d %H:%M')"
  git push
  echo "Successfully backed up and pushed to GitHub."
fi
